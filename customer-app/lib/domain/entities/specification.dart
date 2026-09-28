import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Specification {
	final String description, power;

	const Specification({
		required this.description,
		required this.power
	});


	factory Specification.fromMap(Map<String, dynamic> map) {
		return Specification(
			description: map.getString('description'),
			power: map.getString('power')
		);
	}
}
