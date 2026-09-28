import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/vehicle.dart';

abstract class VehiclesRemoteDataSource {
	Future<List<Vehicle>> fetchList();
	Future<Unit> register(Map<String, dynamic> data);
	Future<Unit> update(String id, Map<String, dynamic> data);
	Future<Unit> delete(String id);
}
