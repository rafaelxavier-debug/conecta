import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/service_order_details.dart';
import 'package:aride/domain/usecases/history/get_service_order_details_params.dart';
import 'package:aride/domain/usecases/history/get_service_order_details_usecase.dart';

class ScheduleServiceOrderDetailsViewModel extends BaseViewModel {
	final GetServiceOrderDetailsUseCase _getServiceOrderDetailsUseCase =
		getIt<GetServiceOrderDetailsUseCase>();

	final ReactiveValue<AppState<ServiceOrderDetails>> _detailsState =
		ReactiveValue<AppState<ServiceOrderDetails>>(AppState.initial());
	ReactiveValue<AppState<ServiceOrderDetails>> get detailsState =>
		_detailsState;

	Future<void> getOrderDetails(String serviceOrderId) async {
		_detailsState.value = AppState.loading();

		final Either<Failure, ServiceOrderDetails> result =
			await _getServiceOrderDetailsUseCase.run(
				GetServiceOrderDetailsParams(serviceOrderId: serviceOrderId)
			);

		result.fold(
			(failure) => _detailsState.value = AppState.error(failure),
			(details) => _detailsState.value = AppState.success(details)
		);
		notifyListeners();
	}
}
