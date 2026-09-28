import 'package:aride/core/extensions/safe_parsing_extension.dart';

class OpeningHours {
	String monday, tuesday, wednesday, thursday, 
		friday, saturday, sunday;

	OpeningHours({
		required this.monday,
		required this.tuesday,
		required this.wednesday,
		required this.thursday,
		required this.friday,
		required this.saturday,
		required this.sunday
	});

	factory OpeningHours.fromJson(Map<String, dynamic> json) {
		return OpeningHours(
			monday: json.getString('monday'),
			tuesday: json.getString('tuesday'),
			wednesday: json.getString('wednesday'),
			thursday: json.getString('thursday'),
			friday: json.getString('friday'),
			saturday: json.getString('saturday'),
			sunday: json.getString('sunday')
		);
	}
}
