import 'package:flutter/material.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class HistoryPositionItem {
	final int id, speed;
	final String address, time;
	final String? statusIcon;
	final double latitude, longitude;

	const HistoryPositionItem({
		this.id = 0,
		this.address = '',
		this.latitude = 0,
		this.longitude = 0,
		this.speed = 0,
		this.time = '',
		this.statusIcon
	});

	factory HistoryPositionItem.fromJson(Map<String, dynamic>? json) {
		if (json == null) return const HistoryPositionItem();

		final String statusIcon = json.getString('status_icon');

		return HistoryPositionItem(
			id: json.getInt('id'),
			address: json.getString('address'),
			latitude: json.getDouble('latitude'),
			longitude: json.getDouble('longitude'),
			speed: json.getInt('speed'),
			time: json.getString('time'),
			statusIcon: statusIcon.isEmpty ? null : statusIcon
		);
	}

	IconData? get icon {
		switch (statusIcon?.toLowerCase()) {
			case 'shield':
				return Icons.shield_outlined;

			case 'lock':
				return Icons.lock_outline;

			default:
				return null;
		}
	}

	Color get iconColor {
		return statusIcon?.toLowerCase() == 'lock' ?
			AppColors.alertRed :
			AppColors.textDark;
	}
}
