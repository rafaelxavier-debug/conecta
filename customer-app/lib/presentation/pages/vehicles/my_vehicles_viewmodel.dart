import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/usecases/vehicle/delete_vehicle_usecase.dart';

class MyVehiclesViewModel extends BaseViewModel {
	final DeleteVehicleUseCase _deleteVehicleUseCase =
		getIt<DeleteVehicleUseCase>();

	final ReactiveValue<List<Vehicle>> _vehicles =
		ReactiveValue<List<Vehicle>>([]);
	List<Vehicle> get vehicles => _vehicles.value;

	final ReactiveValue<Vehicle?> _selectedVehicle =
		ReactiveValue<Vehicle?>(null);
	Vehicle? get selectedVehicle => _selectedVehicle.value;

	final ReactiveValue<String?> _expandedVehicleId =
		ReactiveValue<String?>(null);
	String? get expandedVehicleId => _expandedVehicleId.value;

	final ReactiveValue<AppState<Unit>> _deleteState =
		ReactiveValue<AppState<Unit>>(AppState.initial());
	ReactiveValue<AppState<Unit>> get deleteState => _deleteState;

	void setData(List<Vehicle> list, Vehicle? selected) {
		_vehicles.value = list;
		_selectedVehicle.value =
			selected ?? (list.isNotEmpty ? list.first : null);
		notifyListeners();
	}

	void selectVehicle(Vehicle vehicle) {
		_selectedVehicle.value = vehicle;
		notifyListeners();
	}

	void toggleExpand(String vehicleId) {
		_expandedVehicleId.value =
			_expandedVehicleId.value == vehicleId ? null : vehicleId;
		notifyListeners();
	}

	Future<void> deleteVehicle(String vehicleId) async {
		_deleteState.value = AppState.loading();
		setBusy(true);

		try {
			final Either<Failure, Unit> result = await runBusyFuture(
				_deleteVehicleUseCase.run(DeleteVehicleParams(vehicleId: vehicleId))
			);

			result.fold(
				(failure) {
					_deleteState.value = AppState.error(failure);
					setBusy(false);
				},
				(_) => _onDeleteSuccess(vehicleId)
			);
		} catch (error) {
			_deleteState.value = AppState.error(ErrorHandler.handle(error));
			setBusy(false);
		}
	}

	void _onDeleteSuccess(String vehicleId) {
		final List<Vehicle> updated =
			_vehicles.value.where((v) => v.vehicleId != vehicleId).toList();

		_vehicles.value = updated;

		if (_selectedVehicle.value?.vehicleId == vehicleId) {
			_selectedVehicle.value = updated.isNotEmpty ? updated.first : null;
		}

		_deleteState.value = AppState.success(unit);
		setBusy(false);
		notifyListeners();
	}
}
