import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/domain/usecases/history/get_service_history_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceHistoryViewModel extends FutureViewModel<void> {
	final GetServiceHistoryUseCase _getServiceHistoryUseCase =
		getIt<GetServiceHistoryUseCase>();

	final ReactiveValue<AppState<List<ServiceHistoryItem>>> _historyState =
		ReactiveValue<AppState<List<ServiceHistoryItem>>>(AppState.initial());
	ReactiveValue<AppState<List<ServiceHistoryItem>>> get historyState =>
		_historyState;

	@override
	Future<void> futureToRun() async {
		_historyState.value = AppState.loading();

		final Either<Failure, List<ServiceHistoryItem>> result =
			await _getServiceHistoryUseCase.run(const NoParams());

		result.fold(
			(failure) => _historyState.value = AppState.error(failure),
			(items) {
				if (items.isEmpty) {
					_historyState.value = AppState.empty();

					return;
				}

				_historyState.value = AppState.success(items);
			}
		);
		notifyListeners();
	}
}
