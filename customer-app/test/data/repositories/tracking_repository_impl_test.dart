import 'package:flutter_test/flutter_test.dart';

import 'package:aride/data/models/request/get_address_positions_request.dart';
import 'package:aride/data/models/request/get_history_position_request.dart';
import 'package:aride/data/repositories/tracking_repository_impl.dart';

import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import '../../helpers/fake_dio_api_client.dart';

void main() {
	group('TrackingRepositoryImpl', () {
		test('getHistoryPosition sends request and returns positions', () async {
			final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
				'data': {
					'history': [
						{
							'date': '2026-06-18',
							'positions': [
								{
									'id': 10,
									'address': 'Address 1',
									'latitude': -22.9,
									'longitude': -43.2,
									'speed': 42,
									'time': '09:01:55',
									'status_icon': 'shield',
								},
							],
						},
					],
				},
			});
			final TrackingRepositoryImpl repository = TrackingRepositoryImpl(
				buildFakeDioApiClient(adapter),
			);
			final GetHistoryPositionRequest request = GetHistoryPositionRequest(
				trackedUnitType: 1,
				trackedUnitIntegrationCode: 'unit-1',
				startDatePosition: '2026-06-18T20:31:14.297Z',
				endDatePosition: '2026-06-18T20:31:14.298Z',
			);

			final List<TrackingHistoryDay> result = await repository
					.getHistoryPosition(request);

			expect(adapter.lastOptions?.method, 'GET');
			expect(adapter.lastOptions?.path, '/v1/Position/history-position');
			expect(adapter.lastOptions?.queryParameters, {
				'trackedUnitType': 1,
				'trackedUnitIntegrationCode': 'unit-1',
				'startDatePosition': '2026-06-18T20:31:14.297Z',
				'endDatePosition': '2026-06-18T20:31:14.298Z',
			});
			expect(result.length, 1);
			expect(result.first.date, '2026-06-18');
			expect(result.first.positions.first.id, 10);
			expect(result.first.positions.first.speed, 42);
		});

		test(
			'getHistoryPosition returns an empty list for an empty history',
			() async {
				final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
					'data': {'history': []},
				});
				final TrackingRepositoryImpl repository = TrackingRepositoryImpl(
					buildFakeDioApiClient(adapter),
				);

				final List<TrackingHistoryDay> result = await repository
						.getHistoryPosition(
							GetHistoryPositionRequest(
								trackedUnitType: 1,
								trackedUnitIntegrationCode: 'unit-1',
								startDatePosition: '2026-06-18T00:00:00',
								endDatePosition: '2026-06-18T23:59:59',
							),
						);

				expect(result, isEmpty);
			},
		);

		test(
			'getAddressPositions sends batch request and returns addresses',
			() async {
				final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
					'data': [
						{'address': 'Rua Ator Paulo Gustavo', 'idPosition': 10},
						{'address': 'Avenida Brasil', 'idPosition': 11},
					],
				});
				final TrackingRepositoryImpl repository = TrackingRepositoryImpl(
					buildFakeDioApiClient(adapter),
				);

				final result = await repository.getAddressPositions(const [
					GetAddressPositionRequest(
						idPosition: 10,
						latitude: -22.9,
						longitude: -43.2,
					),
					GetAddressPositionRequest(
						idPosition: 11,
						latitude: -22.8,
						longitude: -43.1,
					),
				]);

				expect(adapter.lastOptions?.method, 'POST');
				expect(adapter.lastOptions?.path, '/v1/Address/get-address-positions');
				expect(adapter.lastOptions?.data, [
					{'idPosition': 10, 'latitude': -22.9, 'longitude': -43.2},
					{'idPosition': 11, 'latitude': -22.8, 'longitude': -43.1},
				]);
				expect(result.map((item) => item.address), [
					'Rua Ator Paulo Gustavo',
					'Avenida Brasil',
				]);
			},
		);

		test('getLastPositions sends get request and returns positions', () async {
			final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
				'data': {
					'data': [
						{
							'id_position': 11,
							'tracked_unit_integration_code': 'unit-2',
							'tracker_slot': 1,
							'tracked_unit': 'Vehicle 2',
							'id_event': 12,
							'ignition': true,
							'valid_gps': true,
							'event_date': '2026-06-18T20:52:37.733Z',
							'update_date': '2026-06-18T20:53:37.733Z',
							'latitude': -23,
							'longitude': -44,
							'address': 'Address 2',
							'speed': 42,
							'backup_battery_level': 75,
							'odometer': 2345.6,
							'event_name': 'Ignition on',
						},
					],
				},
			});
			final TrackingRepositoryImpl repository = TrackingRepositoryImpl(
				buildFakeDioApiClient(adapter),
			);

			final List<TrackingPositionItem> result = await repository
					.getLastPositions();

			expect(adapter.lastOptions?.method, 'GET');
			expect(adapter.lastOptions?.path, '/v1/Position/last-positions');
			expect(result.length, 1);
			expect(result.first.positionId, 11);
			expect(result.first.trackedUnitIntegrationCode, 'unit-2');
			expect(result.first.trackerSlot, 1);
			expect(result.first.trackedUnit, 'Vehicle 2');
			expect(result.first.eventId, 12);
			expect(result.first.isIgnitionOn, true);
			expect(result.first.isGpsValid, true);
			expect(result.first.updateDate, '2026-06-18T20:53:37.733Z');
			expect(result.first.address, 'Address 2');
			expect(result.first.speed, 42);
			expect(result.first.backupBatteryLevel, 75);
			expect(result.first.odometer, 2345.6);
			expect(result.first.eventName, 'Ignition on');
		});

		test('throws exception when status code is invalid', () {
			final FakeHttpClientAdapter adapter = FakeHttpClientAdapter(
				{},
				statusCode: 500,
			);
			final TrackingRepositoryImpl repository = TrackingRepositoryImpl(
				buildFakeDioApiClient(adapter),
			);

			final Future<List<TrackingPositionItem>> future = repository
					.getLastPositions();

			expect(
				future,
				throwsA(
					isA<Exception>().having(
						(error) => error.toString(),
						'message',
						'Exception: Invalid response from server (Status 500)',
					),
				),
			);
		});
	});
}
