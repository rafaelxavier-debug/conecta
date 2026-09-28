class Address {
	final String street,
		number,
		additionalDetails,
		zipcode,
		neighborhood,
		city,
		state,
		country;

	const Address({
		required this.street,
		required this.number,
		required this.additionalDetails,
		required this.zipcode,
		required this.neighborhood,
		required this.city,
		required this.state,
		required this.country,
	});

	Map<String, dynamic> toJson() => {
		'street': street,
		'number': number,
		'additional_details': additionalDetails,
		'zipcode': zipcode,
		'neighborhood': neighborhood,
		'city': city,
		'state': state,
		'country': country,
	};
}
