import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/service/selected_vehicle_service.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/next_revision.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/usecases/history/get_next_revision_params.dart';
import 'package:aride/domain/usecases/history/get_next_revision_usecase.dart';
import 'package:aride/domain/usecases/schedule_service/get_service_types_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ScheduleServiceViewModel extends FutureViewModel<void> {
	final GetServiceTypesUseCase _getServiceTypesUseCase =
		getIt<GetServiceTypesUseCase>();
	final GetNextRevisionUseCase _getNextRevisionUseCase =
		getIt<GetNextRevisionUseCase>();
	final SelectedVehicleService _selectedVehicleService =
		getIt<SelectedVehicleService>();

	final ReactiveValue<AppState<List<ServiceType>>> serviceTypesState =
		ReactiveValue<AppState<List<ServiceType>>>(AppState.initial());

	final ReactiveValue<ServiceType?> selectedServiceType =
		ReactiveValue<ServiceType?>(null);

	final ReactiveValue<NextRevision?> nextRevision =
		ReactiveValue<NextRevision?>(null);

	@override
	Future<void> futureToRun() {
		return Future.wait(<Future<void>>[
			_fetchServiceTypes(),
			_fetchNextRevision()
		]);
	}

	Future<void> _fetchServiceTypes() async {
		serviceTypesState.value = AppState.loading();

		final Either<Failure, List<ServiceType>> result =
			await _getServiceTypesUseCase.run(const NoParams());

		result.fold(
			(failure) => serviceTypesState.value = AppState.error(failure),
			(types) {
				if (types.isEmpty) {
					serviceTypesState.value = AppState.empty();
				} else {
					serviceTypesState.value = AppState.success(types);
				}
			}
		);
		notifyListeners();
	}

	Future<void> _fetchNextRevision() async {
		final Vehicle? vehicle = _selectedVehicleService.vehicle;

		if (vehicle == null || vehicle.vehicleId.isEmpty) return;

		final Either<Failure, NextRevision> result =
			await _getNextRevisionUseCase.run(
				GetNextRevisionParams(vehicleRef: vehicle.vehicleId)
			);

		result.fold(
			(failure) => nextRevision.value = null,
			(revision) => nextRevision.value = revision.hasSuggestion ? revision : null
		);
		notifyListeners();
	}

	void selectServiceType(ServiceType type) {
		selectedServiceType.value = type;
		notifyListeners();
	}
}
