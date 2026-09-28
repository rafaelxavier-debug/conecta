import 'package:aride/core/extensions/safe_parsing_extension.dart';

class ZipCodeAddress {
	final String zipcode,
		street,
		neighborhood,
		city,
		state,
		country;

	const ZipCodeAddress({
		this.zipcode = '',
		this.street = '',
		this.neighborhood = '',
		this.city = '',
		this.state = '',
		this.country = 'BR'
	});

	factory ZipCodeAddress.fromJson(Map<String, dynamic>? json) {
		if (json == null) return const ZipCodeAddress();

		return ZipCodeAddress(
			zipcode: json.getString('zipcode').isNotEmpty ? 
				json.getString('zipcode') : 
				json.getString('zipCode'),
			street: json.getString('street').isNotEmpty ? 
				json.getString('street') : 
				json.getString('logradouro'),
			neighborhood: json.getString('neighborhood').isNotEmpty ? 
				json.getString('neighborhood') : 
				json.getString('bairro'),
			city: json.getString('city').isNotEmpty ? 
				json.getString('city') : 
				json.getString('localidade'),
			state: json.getString('state').isNotEmpty ? 
				json.getString('state') : 
				json.getString('uf'),
			country: json.getString('country').isNotEmpty ? 
				json.getString('country') :
				'BR'
		);
	}
}
