import 'package:aride/core/extensions/safe_parsing_extension.dart';

class PositionAddress {
	final int idPosition;
	final String address;

	const PositionAddress({
		required this.idPosition,
		required this.address
	});

	factory PositionAddress.fromJson(Map<String, dynamic>? json) {
		if (json == null) {
			return const PositionAddress(
				idPosition: 0,
				address: ''
			);
		}

		return PositionAddress(
			idPosition: json.getInt('idPosition'),
			address: json.getString('address')
		);
	}
}
