import 'package:dartz/dartz.dart';

import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/core/errors/failures/unknown_failure.dart';
import 'package:aride/core/extensions/error_data_extension.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/datasources/vehicles_remote_datasource.dart';

class VehiclesRemoteDataSourceImpl implements VehiclesRemoteDataSource {
	static const String _urlVehicles = 'v2/vehicles';

	final DioApiClient _client;

	VehiclesRemoteDataSourceImpl(this._client);

	@override
	Future<List<Vehicle>> fetchList() async {
		final response = await _client.get(_urlVehicles);

		if (response.statusCode == 200) {
			final data = response.data;

			if (data.containsKey('data')) {
				final list = data['data'];

				if (list is List) {
					return list
						.map((item) => Vehicle.fromMap(item as Map<String, dynamic>))
						.toList();
				}

				throw Exception('Unexpected response format');
			}

			return List.empty();
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<Unit> register(Map<String, dynamic> data) async {
		final response = await _client.post(
			_urlVehicles,
			data: data
		);
		final Map<String, dynamic> responseData = response.data as Map<String, dynamic>;

		if (response.statusCode == 201) {

			return unit;
		}

		if (responseData.containsKey('erros')) {
			final ({ String code, String message }) error = responseData.getErrorData;
			throw UnknownFailure(error.code, error.message);
		}

		throw Exception('Unable to register vehicle');
	}

	@override
	Future<Unit> update(
		String id,
		Map<String, dynamic> data
	) async {
		final response = await _client.put(
			'$_urlVehicles/$id',
			data: data
		);
		final Map<String, dynamic> responseData = response.data as Map<String, dynamic>;

		if (response.statusCode == 200) {

			return unit;
		}

		if (responseData.containsKey('erros')) {
			final ({ String code, String message }) error = responseData.getErrorData;
			throw UnknownFailure(error.code, error.message);
		}

		throw Exception('Unable to update vehicle data');
	}

	@override
	Future<Unit> delete(String id) async {
		final response = await _client.delete('$_urlVehicles/$id');
		final Map<String, dynamic> responseData = response.data as Map<String, dynamic>;

		if (response.statusCode == 200) {

			return unit;
		}

		if (responseData.containsKey('erros')) {
			final ({ String code, String message }) error = responseData.getErrorData;
			throw UnknownFailure(error.code, error.message);
		}

		throw Exception('Unable to delete vehicle');
	}
}
