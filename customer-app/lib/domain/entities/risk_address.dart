import 'package:aride/core/extensions/safe_parsing_extension.dart';

class RiskAddress {
	String street, number, additionalDetails, zipcode,
		neighborhood, city, state, country;

	RiskAddress({
		this.street = '',
		this.number = '',
		this.additionalDetails = '',
		this.zipcode = '',
		this.neighborhood = '',
		this.city = '',
		this.state = '',
		this.country = ''
	});

	factory RiskAddress.fromJson(Map<String, dynamic>? json) {
		if (json == null) return RiskAddress();

		return RiskAddress(
			street: json.getString('street'),
			number: json.getString('number'),
			additionalDetails: json.getString('additional_details'),
			zipcode: json.getString('zipcode'),
			neighborhood: json.getString('neighborhood'),
			city: json.getString('city'),
			state: json.getString('state'),
			country: json.getString('country')
		);
	}
}
