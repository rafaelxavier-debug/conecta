import 'package:flutter_test/flutter_test.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

void main() {
	group('TrackingPositionItem', () {
		test('preserves presentation transformations from tracking position mapper', () {
			final TrackingPositionItem position = TrackingPositionItem.fromJson({
				'tracked_unit': 'Vehicle 1',
				'tracked_unit_integration_code': 'unit-1',
				'tracker_slot': 2,
				'valid_gps': true,
				'event_date': '2026-07-24T19:29:00.071Z',
				'update_date': '2026-07-24T19:30:00.071Z',
				'speed': 42,
				'backup_battery_level': 75.9,
				'odometer': 1234.8
			});

			expect(position.name, 'Vehicle 1');
			expect(position.lastUpdatedAt, '2026-07-24T19:30:00.071Z');
			expect(position.trackerUnitIntegrationCode, 'unit-1');
			expect(position.trackerUnitType, 1);
			expect(position.batteryPercent, 75);
			expect(position.speedKmh, 42);
			expect(position.odometerKm, 1234);
			expect(position.hasTelemetry, true);
			expect(position.trackerOrder, 2);
		});

		test('uses event date when update date is empty', () {
			final TrackingPositionItem position = TrackingPositionItem.fromJson({
				'event_date': '2026-07-24T19:29:00.071Z'
			});

			expect(position.lastUpdatedAt, '2026-07-24T19:29:00.071Z');
		});

		test('keeps defaults for fields not supported by the API', () {
			final TrackingPositionItem position = TrackingPositionItem();

			expect(position.isSafeZoneEnabled, false);
			expect(position.safeZoneRadiusMeters, 50);
			expect(position.trackerUnitType, 1);
		});
	});
}
