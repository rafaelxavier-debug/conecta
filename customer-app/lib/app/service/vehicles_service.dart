import 'package:aride/domain/entities/vehicle.dart';

class VehiclesService {
	List<Vehicle> _vehicles = const [];
	List<Vehicle> get vehicles => _vehicles;

	void setVehicles(List<Vehicle> vehicles) {
		_vehicles = vehicles;
	}
}
