import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/vehicle.dart';

abstract class VehicleRepository {
	Future<List<Vehicle>> getList();
	Future<Unit> register(Map<String, dynamic> vehicleData);
	Future<Unit> update(String vehicleId, Map<String, dynamic> vehicleData);
	Future<Unit> delete(String vehicleId);
	Future<void> clearCache();
}
