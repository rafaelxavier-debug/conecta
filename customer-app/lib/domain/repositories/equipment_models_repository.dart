import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/equipment/equipment_type.dart';

abstract class EquipmentModelsRepository {
	List<EquipmentType> getTypes();
	Future<List<EquipmentModel>> getModels(int? typeId);
}
