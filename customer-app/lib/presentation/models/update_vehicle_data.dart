import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';

class UpdateVehicleData {
	List<EquipmentType> equipmentTypes;
	List<EquipmentModel> equipmentModels;

	UpdateVehicleData({
		required this.equipmentTypes,
		required this.equipmentModels
	});
}
