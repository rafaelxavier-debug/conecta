import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/entities/service_quote_decision.dart';
import 'package:aride/domain/entities/service_quote_item.dart';
import 'package:aride/domain/entities/session_user.dart';
import 'package:aride/domain/usecases/quote/decide_quote_params.dart';
import 'package:aride/domain/usecases/quote/decide_quote_usecase.dart';
import 'package:aride/domain/usecases/quote/get_quote_details_params.dart';
import 'package:aride/domain/usecases/quote/get_quote_details_usecase.dart';

class ScheduleServiceQuoteDetailsViewModel extends BaseViewModel {
	final GetQuoteDetailsUseCase _getQuoteDetailsUseCase =
		getIt<GetQuoteDetailsUseCase>();
	final DecideQuoteUseCase _decideQuoteUseCase = getIt<DecideQuoteUseCase>();
	final TokenProvider _tokenProvider = getIt<TokenProvider>();

	final ReactiveValue<AppState<ServiceQuote>> _quoteState =
		ReactiveValue<AppState<ServiceQuote>>(AppState.initial());
	ReactiveValue<AppState<ServiceQuote>> get quoteState => _quoteState;

	final ReactiveValue<AppState<void>> _decisionState =
		ReactiveValue<AppState<void>>(AppState.initial());
	ReactiveValue<AppState<void>> get decisionState => _decisionState;

	final ReactiveValue<Set<String>> _refusedItemIds =
		ReactiveValue<Set<String>>(<String>{});
	ReactiveValue<Set<String>> get refusedItemIds => _refusedItemIds;

	final ReactiveValue<bool> _emptySelection = ReactiveValue<bool>(false);
	ReactiveValue<bool> get emptySelection => _emptySelection;

	final ReactiveValue<bool> _signatureRequested = ReactiveValue<bool>(false);
	ReactiveValue<bool> get signatureRequested => _signatureRequested;

	final ReactiveValue<bool> _refusalNoteRequested = ReactiveValue<bool>(false);
	ReactiveValue<bool> get refusalNoteRequested => _refusalNoteRequested;

	ServiceQuote? get _quote => _quoteState.value.data;

	bool get isQuoteApproved => _quote?.isApproved ?? false;

	double get approvedTotal {
		final ServiceQuote? quote = _quote;
		if (quote == null) return 0;

		if (!quote.isWaitingAnswer) return quote.totalValue;

		return quote.items
			.where((ServiceQuoteItem item) => !isRefused(item.id))
			.fold(0, (double total, ServiceQuoteItem item) => total + item.subtotal);
	}

	Future<void> getQuoteDetails(String quoteId) async {
		_quoteState.value = AppState.loading();

		final Either<Failure, ServiceQuote> result = await runBusyFuture(
			_getQuoteDetailsUseCase.run(GetQuoteDetailsParams(quoteId: quoteId))
		);

		result.fold(
			(failure) => _quoteState.value = AppState.error(failure),
			(quote) => _quoteState.value = AppState.success(quote)
		);
		notifyListeners();
	}

	bool isRefused(String itemId) => _refusedItemIds.value.contains(itemId);

	void toggleItem(String itemId) {
		final Set<String> refused = <String>{ ..._refusedItemIds.value };

		if (!refused.remove(itemId)) refused.add(itemId);

		_refusedItemIds.value = refused;
		notifyListeners();
	}

	void approve() {
		final ServiceQuote? quote = _quote;
		if (quote == null) return;

		final bool nothingApproved = quote.items.isNotEmpty &&
			quote.items.every((ServiceQuoteItem item) => isRefused(item.id));

		if (nothingApproved) {
			_emptySelection.value = true;

			return;
		}

		_signatureRequested.value = true;
	}

	void acknowledgeEmptySelection() {
		_emptySelection.value = false;
	}

	void acknowledgeSignatureRequest() {
		_signatureRequested.value = false;
	}

	Future<void> confirmApproval(Uint8List signature) async {
		final ServiceQuote? quote = _quote;
		if (quote == null) return;

		final SessionUser? user = await _currentUser();

		await _decide(
			quote.id,
			ServiceQuoteDecision.approve(
				refusedItemIds: _refusedItemIds.value.toList(),
				signatureName: user?.fullName ?? user?.givenName ?? '',
				signature: signature
			)
		);
	}

	Future<SessionUser?> _currentUser() async {
		final String? token = await _tokenProvider.getValidAccessToken(false);
		if (token == null) return null;

		return SessionUser.fromToken(token);
	}

	Future<void> _decide(String quoteId, ServiceQuoteDecision decision) async {
		_decisionState.value = AppState.loading();

		final Either<Failure, ServiceQuote> result = await runBusyFuture(
			_decideQuoteUseCase.run(
				DecideQuoteParams(quoteId: quoteId, decision: decision)
			)
		);

		result.fold(
			(failure) => _decisionState.value = AppState.error(failure),
			(quote) {
				_quoteState.value = AppState.success(quote);
				_decisionState.value = AppState.success(null);
			}
		);
		notifyListeners();
	}

	void refuse() {
		if (_quote == null) return;

		_refusalNoteRequested.value = true;
	}

	void acknowledgeRefusalNoteRequest() {
		_refusalNoteRequested.value = false;
	}

	Future<void> confirmRefusal(String note) async {
		final ServiceQuote? quote = _quote;
		if (quote == null || note.isEmpty) return;

		await _decide(quote.id, ServiceQuoteDecision.refuse(note: note));
	}
}
