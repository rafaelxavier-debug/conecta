import 'package:aride/domain/entities/vehicle.dart';

abstract class VehiclesLocalDataSource {
	static const String boxVehicles = 'vehicles';

	Future<void> cacheVehicles(List<Vehicle> vehicles);
	Future<List<Vehicle>> getCachedVehicles();
	Future<void> clearCache();
}
