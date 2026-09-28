import 'package:stacked/stacked.dart';

import 'package:aride/app/service/selected_vehicle_service.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/vehicle.dart';

class VehicleHeaderViewModel extends BaseViewModel {
	final SelectedVehicleService _selectedVehicleService = getIt<SelectedVehicleService>();
	final ReactiveValue<Vehicle?> _selected = ReactiveValue<Vehicle?>(null);

	Vehicle? get selectedVehicle => _selected.value;

	void syncSelection(List<Vehicle> vehicles) {
		if (vehicles.isEmpty) {
			_initVehicle(null);

			return;
		}

		final Vehicle? current = _selected.value ?? _selectedVehicleService.vehicle;
		if (current == null) {
			_initVehicle(vehicles.first);

			return;
		}

		final List<Vehicle> matched = vehicles
			.where((v) => v.vehicleId == current.vehicleId)
			.toList();

		_initVehicle(matched.isEmpty ? vehicles.first : matched.first);
	}

	void _initVehicle(Vehicle? vehicle) {
		_selected.value = vehicle;

		_selectedVehicleService.setVehicle(vehicle);
		notifyListeners();
	}

	void selectVehicle(Vehicle vehicle) {
		_selected.value = vehicle;

		_selectedVehicleService.setVehicle(vehicle);
		notifyListeners();
	}
}
