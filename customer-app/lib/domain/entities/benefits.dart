import 'package:aride/core/extensions/safe_parsing_extension.dart';

class Benefits {
	int id;
	String name, description, providerName, link, coupon, discount, pathImage;

	Benefits({
		required this.id,
		required this.name,
		required this.description,
		required this.providerName,
		required this.link,
		required this.coupon,
		required this.discount,
		required this.pathImage
	});

	factory Benefits.fromMap(Map<String, dynamic> json) {
		return Benefits(
			id: json.getInt('id'),
			name: json.getString('name'),
			description: json.getString('description'),
			providerName: json.getString('provider_name'),
			link: json.getString('link'),
			coupon: json.getString('coupon'),
			discount: json.getString('discount'),
			pathImage: json.getString('path_image')
		);
	}
}
