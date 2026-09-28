import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/usecases/quote/get_quotes_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceQuotesViewModel extends FutureViewModel<void> {
	final GetQuotesUseCase _getQuotesUseCase = getIt<GetQuotesUseCase>();

	final ReactiveValue<AppState<List<ServiceQuote>>> _quotesState =
		ReactiveValue<AppState<List<ServiceQuote>>>(AppState.initial());
	ReactiveValue<AppState<List<ServiceQuote>>> get quotesState => _quotesState;

	@override
	Future<void> futureToRun() => loadQuotes();

	Future<void> loadQuotes() async {
		_quotesState.value = AppState.loading();

		final Either<Failure, List<ServiceQuote>> result =
			await _getQuotesUseCase.run(const NoParams());

		result.fold(
			(failure) => _quotesState.value = AppState.error(failure),
			(quotes) => _quotesState.value = quotes.isEmpty ?
				AppState.empty() :
				AppState.success(quotes)
		);
		notifyListeners();
	}
}
