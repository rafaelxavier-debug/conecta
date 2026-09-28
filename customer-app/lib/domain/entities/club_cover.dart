import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ClubCover {
	int clubCoverId, iconId;
	String name, iconClass, description;

	ClubCover({
		this.clubCoverId = 0,
		this.iconId = 0,
		this.name = '',
		this.iconClass = '',
		this.description = '',
	});

	factory ClubCover.fromJson(Map<String, dynamic>? json) {
		if (json == null) return ClubCover();

		final String name = json.getString('name').isNotEmpty
				? json.getString('name')
				: json.getString('club_cover_name');

		return ClubCover(
			clubCoverId: json.getInt('club_cover_id'),
			iconId: json.getInt('icon_id'),
			name: name,
			iconClass: json.getString('icon_class'),
			description: json.getString('description'),
		);
	}
}
