import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Trailer {
	final String integrationCode, name, identification;

	Trailer({
		this.integrationCode = '',
		this.name = '',
		this.identification = ''
	});

	factory Trailer.fromJson(Map<String, dynamic>? json) {
		if (json == null) return Trailer();

		return Trailer(
			integrationCode: json.getString('integration_code'),
			name: json.getString('name'),
			identification: json.getString('identification'),
		);
	}
}
