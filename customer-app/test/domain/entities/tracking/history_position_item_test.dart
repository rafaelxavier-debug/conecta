import 'package:flutter_test/flutter_test.dart';

import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';

void main() {
	test('maps grouped tracking history contract', () {
		final TrackingHistoryDay day = TrackingHistoryDay.fromJson({
			'date': '2026-05-25',
			'positions': [
				{
					'id': 1,
					'address': 'Ator Paulo Gustavo St.',
					'latitude': -22.8944,
					'longitude': -43.1033,
					'speed': 35,
					'time': '09:01:55',
					'status_icon': 'shield'
				}
			]
		});

		expect(day.date, '2026-05-25');
		expect(day.positions, hasLength(1));

		final HistoryPositionItem position = day.positions.first;
		expect(position.id, 1);
		expect(position.address, 'Ator Paulo Gustavo St.');
		expect(position.latitude, -22.8944);
		expect(position.longitude, -43.1033);
		expect(position.speed, 35);
		expect(position.time, '09:01:55');
		expect(position.statusIcon, 'shield');
	});

	test('maps null status icon as null', () {
		final HistoryPositionItem position = HistoryPositionItem.fromJson({
			'status_icon': null
		});

		expect(position.statusIcon, isNull);
	});
}
