import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

class ServiceOrderChecklistItem {
	final String title, status, note;

	bool get isOk {
		final String normalizedStatus = status.normalize();

		return normalizedStatus.contains('ok') ||
			normalizedStatus.contains('conclu') ||
			normalizedStatus.contains('aprovad') ||
			normalizedStatus.contains('bom');
	}

	ServiceOrderChecklistItem({
		required this.title,
		required this.status,
		required this.note
	});

	factory ServiceOrderChecklistItem.fromJson(Map<String, dynamic> json) {
		return ServiceOrderChecklistItem(
			title: json.getString('titulo'),
			status: json.getString('status'),
			note: json.getString('observacao')
		);
	}
}
