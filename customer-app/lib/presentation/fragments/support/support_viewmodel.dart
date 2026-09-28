import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/support/support.dart';
import 'package:aride/domain/usecases/get_support_list_usecase.dart';

class SupportViewModel extends FutureViewModel<void> {
	final GetSupportListUseCase _getSupportListUseCase;

	final ReactiveValue<AppState<List<Support>>> _supportState = 
		ReactiveValue<AppState<List<Support>>>(AppState.initial());
	ReactiveValue<AppState<List<Support>>> get supportState => _supportState;

	SupportViewModel({
		required GetSupportListUseCase getSupportListUseCase
	}) : _getSupportListUseCase = getSupportListUseCase;

	@override
	Future<void> futureToRun() async {
		await _fetchSupportList();
	}

	Future<void> _fetchSupportList() async {
		_supportState.value = AppState.loading();

		final Either<Failure, List<Support>> result = await runBusyFuture(
			_getSupportListUseCase.run(NoParams())
		);

		result.fold(
			(failure) => _supportState.value = AppState.error(failure),
			(support) => _supportState.value = AppState.success(support)
		);
	}
}
