import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/domain/usecases/history/get_open_service_orders_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceOpenOrdersViewModel extends FutureViewModel<void> {
	final GetOpenServiceOrdersUseCase _getOpenServiceOrdersUseCase =
		getIt<GetOpenServiceOrdersUseCase>();

	final ReactiveValue<AppState<List<ServiceHistoryItem>>> _ordersState =
		ReactiveValue<AppState<List<ServiceHistoryItem>>>(AppState.initial());
	ReactiveValue<AppState<List<ServiceHistoryItem>>> get ordersState =>
		_ordersState;

	@override
	Future<void> futureToRun() async {
		_ordersState.value = AppState.loading();

		final Either<Failure, List<ServiceHistoryItem>> result =
			await _getOpenServiceOrdersUseCase.run(const NoParams());

		result.fold(
			(failure) => _ordersState.value = AppState.error(failure),
			(items) => _ordersState.value = items.isEmpty ?
				AppState.empty() :
				AppState.success(items)
		);
		notifyListeners();
	}
}
