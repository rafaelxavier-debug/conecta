import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/credit_card/credit_card_info.dart';
import 'package:aride/domain/usecases/credit_card/get_credit_cards_list_usecase.dart';
import 'package:aride/domain/usecases/credit_card/delete_credit_card_usecase.dart';
import 'package:aride/domain/usecases/contract/set_card_contract_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class CreditCardViewModel extends BaseViewModel {
	final GetCreditCardsListUseCase _getCreditCardsListUseCase;
	final DeleteCreditCardUseCase _deleteCreditCardUseCase;
	final SetContractCardUseCase _setContractCardUseCase;

	final ReactiveValue<CreditCardInfo?> _selectedCard = ReactiveValue<CreditCardInfo?>(null);
	ReactiveValue<CreditCardInfo?> get selectedCard => _selectedCard;

	final ReactiveValue<AppState<Unit>> _deleteState = ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get deleteState => _deleteState;

	final ReactiveValue<AppState<Unit>> _setDefaultState = ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get setDefaultState => _setDefaultState;

	final ReactiveValue<AppState<List<CreditCardInfo>>> _creditCardsState =
		ReactiveValue<AppState<List<CreditCardInfo>>>(AppState.initial());
	ReactiveValue<AppState<List<CreditCardInfo>>> get creditCardsState => _creditCardsState;

	String? _defaultCardId;

	CreditCardViewModel({
		required GetCreditCardsListUseCase getCreditCardsListUseCase,
		required DeleteCreditCardUseCase deleteCreditCardUseCase,
		required SetContractCardUseCase setContractCardUseCase
	}) : _getCreditCardsListUseCase = getCreditCardsListUseCase,
		_deleteCreditCardUseCase = deleteCreditCardUseCase,
		_setContractCardUseCase = setContractCardUseCase;

	Future<void> fetchCreditCards({String? defaultCardId}) async {
		_creditCardsState.value = AppState.loading();
		_defaultCardId = defaultCardId ?? _defaultCardId;

		final Either<Failure, List<CreditCardInfo>> result = await runBusyFuture(
			_getCreditCardsListUseCase.run(NoParams())
		);

		result.fold(
			(failure) => _creditCardsState.value = AppState.error(failure),
			(creditCards) {
				_handleCreditCardsSuccess(creditCards);
			}
		);
	}

	Future<void> setAsDefault({
		required String contractHash,
		required String cardId,
	}) async {
		_setDefaultState.value = AppState.loading();

		final result = await runBusyFuture(
			_setContractCardUseCase.run(
				SetContractCardParams(
					contractHash: contractHash,
					cardId: cardId,
				),
			),
		);

		result.fold(
			(failure) => _setDefaultState.value = AppState.error(failure),
			(updatedContract) => _handleSetDefaultSuccess(cardId),
		);
	}

	Future<void> deleteCreditCard(String cardId) async {
		_deleteState.value = AppState.loading();

		final result = await runBusyFuture(
			_deleteCreditCardUseCase.run(DeleteCreditCardParams(cardId: cardId)),
		);

		result.fold(
			(failure) => _deleteState.value = AppState.error(failure),
			(_) async {
				_deleteState.value = AppState.success(unit);

				if (_defaultCardId == cardId) {
					_defaultCardId = null;
				}

				if (_selectedCard.value?.id == cardId) { 
					_selectedCard.value = null;
				}
				
				await fetchCreditCards(defaultCardId: _defaultCardId);
				
			}
		);
	}

	void selectCard(CreditCardInfo card) {
		_selectedCard.value = card;
		notifyListeners();
	}

	void _handleCreditCardsSuccess(List<CreditCardInfo> creditCards) {
		_resetDefaultFlags(creditCards);
		_applyDefaultCard(creditCards);
		_selectCard(creditCards);

		_creditCardsState.value = AppState.success(creditCards);
	}

	void _resetDefaultFlags(List<CreditCardInfo> cards) {
		for (final c in cards) {
			c.isDefault = false;
		}
	}

	void _applyDefaultCard(List<CreditCardInfo> cards) {
		final String? defaultId = _defaultCardId?.trim();
		if (defaultId == null || defaultId.isEmpty) return;

		for (final c in cards) {
			c.checkIfDefault(defaultId);
		}
	}

	void _selectCard(List<CreditCardInfo> cards) {
		final CreditCardInfo defaultCard = cards.firstWhere(
			(card) => card.isDefault,
			orElse: () => CreditCardInfo(),
		);

		if (defaultCard.id.isNotEmpty) {
			_selectedCard.value = defaultCard;
		} else if (cards.isNotEmpty) {
			_selectedCard.value = cards.first;
		} else {
			_selectedCard.value = null;
		}
	}

	Future<void> _handleSetDefaultSuccess(String cardId) async {
		_setDefaultState.value = AppState.success(unit);

		_defaultCardId = cardId;

		await fetchCreditCards(defaultCardId: _defaultCardId);

		_selectCardById(cardId);
	}

	void _selectCardById(String cardId) {
		final list = _creditCardsState.value.data ?? [];

		final CreditCardInfo selected = list.firstWhere(
			(c) => c.id == cardId,
			orElse: () => CreditCardInfo(),
		);

		if (selected.id.isNotEmpty) {
			_selectedCard.value = selected;
		}
	}




}
