import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/datasources/vehicles_local_datasource.dart';
import 'package:aride/domain/datasources/vehicles_remote_datasource.dart';

class VehiclesRepositoryImpl implements VehicleRepository {
	final VehiclesRemoteDataSource remote;
	final VehiclesLocalDataSource local;

	VehiclesRepositoryImpl({
		required this.remote,
		required this.local
	});

	@override
	Future<List<Vehicle>> getList() async {
		final List<Vehicle> localVehicles = await local.getCachedVehicles();
		if (localVehicles.isNotEmpty) {
			return localVehicles;
		}

		final List<Vehicle> remoteVehicles = await remote.fetchList();

		await local.cacheVehicles(remoteVehicles);

		return remoteVehicles;
	}

	@override
	Future<Unit> register(Map<String, dynamic> vehicleData) async {
		return remote.register(vehicleData);
	}

	@override
	Future<Unit> update(
		String vehicleId,
		Map<String, dynamic> vehicleData
	) async {
		return remote.update(vehicleId, vehicleData);
	}

	@override
	Future<Unit> delete(String vehicleId) async {
		return remote.delete(vehicleId);
	}

	@override
	Future<void> clearCache() async {
		await local.clearCache();
	}
}
