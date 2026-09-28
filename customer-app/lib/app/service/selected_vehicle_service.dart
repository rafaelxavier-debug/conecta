import 'package:aride/domain/entities/vehicle.dart';

class SelectedVehicleService {
	Vehicle? _vehicle;
	Vehicle? get vehicle => _vehicle;

	void setVehicle(Vehicle? vehicle) {
		_vehicle = vehicle;
	}
}
