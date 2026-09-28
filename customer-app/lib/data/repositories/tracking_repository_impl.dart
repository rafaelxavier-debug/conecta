import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/data/models/request/get_address_positions_request.dart';
import 'package:aride/data/models/request/get_history_position_request.dart';

import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';

class TrackingRepositoryImpl implements TrackingRepository {
	static const String _urlAddressPositions =
		'/v1/Address/get-address-positions',
		_urlHistoryPosition = '/v1/Position/history-position',
		_urlLastPositions = '/v1/Position/last-positions';

	final DioApiClient _client;

	TrackingRepositoryImpl(this._client);

	@override
	Future<List<TrackingPositionItem>> getLastPositions() async {
		final response = await _client.get(_urlLastPositions);

		if (response.statusCode == 200) {
			if (response.data.containsKey('data') &&
				response.data['data'] is Map<String, dynamic>
			) {
				return _getTrackingPositions(response.data);
			}

			throw Exception('Unexpected response format');
		}

		throw Exception(
			'Invalid response from server (Status ${response.statusCode})',
		);
	}

	List<TrackingPositionItem> _getTrackingPositions(dynamic data) {
		if (data is Map<String, dynamic>) {
			final dynamic nestedData = data['data'];

			if (nestedData is Map<String, dynamic>) {
				return _getTrackingPositions(nestedData['data']);
			}

			return _getTrackingPositions(nestedData);
		}

		if (data is! List) return [];

		return data
				.whereType<Map<String, dynamic>>()
				.map(TrackingPositionItem.fromJson)
				.toList();
	}

	@override
	Future<List<TrackingHistoryDay>> getHistoryPosition(
		GetHistoryPositionRequest request,
	) async {
		final response = await _client.get(
			_urlHistoryPosition,
			query: {
				'trackedUnitType': request.trackedUnitType,
				'trackedUnitIntegrationCode': request.trackedUnitIntegrationCode,
				'startDatePosition': request.startDatePosition,
				'endDatePosition': request.endDatePosition,
			},
		);

		if (response.statusCode == 200) {
			if (response.data is Map<String, dynamic>) {
				final dynamic history = (response.data['data'] is Map<String, dynamic>
					? response.data['data'] as Map<String, dynamic>
					: response.data)['history'];

				if (history is List) {
					return history
							.whereType<Map<String, dynamic>>()
							.map(TrackingHistoryDay.fromJson)
							.toList();
				}
			}

			throw Exception('Unexpected response format');
		}

		throw Exception(
			'Invalid response from server (Status ${response.statusCode})',
		);
	}

	@override
	Future<List<PositionAddress>> getAddressPositions(
		List<GetAddressPositionRequest> requests,
	) async {
		final response = await _client.post(
			_urlAddressPositions,
			data: requests.map((request) => request.toJson()).toList(),
		);

		if (response.statusCode == 200) {
			final dynamic data = response.data is Map<String, dynamic>
				? response.data['data']
				: null;

			if (data is List) {
				return data
					.whereType<Map<String, dynamic>>()
					.map(PositionAddress.fromJson)
					.toList();
			}

			throw Exception('Unexpected response format');
		}

		throw Exception(
			'Invalid response from server (Status ${response.statusCode})'
		);
	}
}
