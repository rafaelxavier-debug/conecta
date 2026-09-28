import 'package:aride/core/extensions/safe_parsing_extension.dart';

class EquipmentColor {
	final int id;
	final String name, hexaCode;

	const EquipmentColor({
		required this.id,
		required this.name,
		required this.hexaCode
	});

	factory EquipmentColor.fromMap(Map<String, dynamic> map) {
		return EquipmentColor(
			id: map.getInt('id'),
			name: map.getString('name'),
			hexaCode: map.getString('hexa_code')
		);
	}
}
