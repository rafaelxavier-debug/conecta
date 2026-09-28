import 'package:aride/core/extensions/safe_parsing_extension.dart';

extension VehicleLabelExtension on Map<String, dynamic> {
	String vehicleLabel(String key) {
		final dynamic vehicle = this[key];

		if (vehicle is! Map<String, dynamic>) return '';

		return [
			vehicle.getString('marca'),
			vehicle.getString('modelo'),
			vehicle.getString('placa')
		].where((String part) => part.isNotEmpty).join(' ');
	}
}
