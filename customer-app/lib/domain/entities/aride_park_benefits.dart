import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ArideParkBenefits {
	String? name, description, icon;

	ArideParkBenefits({
		this.name,
		this.description,
		this.icon
	});

	factory ArideParkBenefits.fromJson(Map<String, dynamic>? json) {
		if (json == null) return ArideParkBenefits();

		return ArideParkBenefits(
			name: json.getString('name'),
			description: json.getString('description'),
			icon: json.getString('icon')
		);
	}
}
