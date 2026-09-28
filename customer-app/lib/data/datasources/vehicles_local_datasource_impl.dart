import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import 'package:aride/domain/datasources/vehicles_local_datasource.dart';
import 'package:aride/domain/entities/vehicle.dart';

class VehiclesLocalDataSourceImpl implements VehiclesLocalDataSource {
	final Box<String> box;

	VehiclesLocalDataSourceImpl(this.box);

	String get _boxVehicles => VehiclesLocalDataSource.boxVehicles;

	@override
	Future<void> cacheVehicles(List<Vehicle> vehicles) async {
		final listAsMap = vehicles.map((e) => e.toMap()).toList();
		await box.put(_boxVehicles, jsonEncode(listAsMap));
	}

	@override
	Future<List<Vehicle>> getCachedVehicles() async {
		final String? jsonString = box.get(_boxVehicles);
		if (jsonString == null) return [];

		final List<dynamic> decoded = jsonDecode(jsonString);

		return decoded
			.map((e) => Vehicle.fromMap(e))
			.toList();
	}

	@override
	Future<void> clearCache() async {
		await box.delete(_boxVehicles);
	}
}
