import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ContractProductCover {
	final String name;
	final String description;
	final String icon;

	const ContractProductCover({
		required this.name,
		required this.description,
		required this.icon,
	});

	factory ContractProductCover.fromJson(Map<String, dynamic>? json) {
		if (json == null) {
			return const ContractProductCover(
				name: '',
				description: '',
				icon: '',
			);
		}

		return ContractProductCover(
			name: json.getString('name'),
			description: json.getString('description'),
			icon: json.getString('icon'),
		);
	}
}
