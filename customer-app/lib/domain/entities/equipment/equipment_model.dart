import 'package:aride/domain/entities/equipment/equipment_color.dart';
import 'package:aride/domain/entities/specification.dart';

import 'package:aride/core/extensions/safe_parsing_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';

class EquipmentModel {
	final int equipmentTypeId;
	final String id, name, description, typeOfEquipment,
		userManualLink, mainPhotoLink, equipmentTypeDescription;

	final List<String> power;
	final List<Specification> specification;
	final List<EquipmentColor> colors;


	String get searchableText =>
		'$name $description $power $equipmentTypeDescription'.normalize();

	const EquipmentModel({
		required this.equipmentTypeId,
		required this.id,
		required this.name,
		required this.description,
		required this.typeOfEquipment,
		required this.userManualLink,
		required this.mainPhotoLink,
		required this.equipmentTypeDescription,
		required this.power,
		required this.specification,
		required this.colors
	});

	factory EquipmentModel.fromMap(Map<String, dynamic> map) {
		return EquipmentModel(
			equipmentTypeId: map.getInt('equipment_type_id'),
			id: map.getString('id'),
			name: map.getString('name'),
			description: map.getString('description'),
			typeOfEquipment: map.getString('type_of_equipment'),
			userManualLink: map.getString('user_manual_link'),
			mainPhotoLink: map.getString('main_photo_link'),
			equipmentTypeDescription: map.getString('equipment_type_description'),
			power: (map['power'] as List<dynamic>?)
				?.map((e) => e.toString())
				.toList() ?? [],
			specification: (map['specification'] as List<dynamic>?) 
				?.map((e) => Specification.fromMap(e))
				.toList() ?? [],
			colors: (map['colors'] as List<dynamic>?)
				?.map((e) => EquipmentColor.fromMap(e))
				.toList() ?? []
		);
	}
}
