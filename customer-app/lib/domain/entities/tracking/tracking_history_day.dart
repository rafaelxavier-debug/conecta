import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/domain/entities/tracking/history_position_item.dart';

class TrackingHistoryDay {
	final String date;
	final List<HistoryPositionItem> positions;

	const TrackingHistoryDay({required this.date, required this.positions});

	factory TrackingHistoryDay.fromJson(Map<String, dynamic>? json) {
		if (json == null) {
			return const TrackingHistoryDay(date: '', positions: []);
		}

		final dynamic positions = json['positions'];

		return TrackingHistoryDay(
			date: json.getString('date'),
			positions: positions is List ?
				positions
					.whereType<Map<String, dynamic>>()
					.map(HistoryPositionItem.fromJson)
					.toList() :
				[]
		);
	}
}
