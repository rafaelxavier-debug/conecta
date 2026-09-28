import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/entities/equipment/equipment_model.dart';

class StartData {
	List<Vehicle> vehicles;
	List<EquipmentModel> equipmentModels;
	List<Benefits> benefits;
	List<Contract> contracts;

	StartData({
		this.vehicles = const [],
		this.equipmentModels = const [],
		this.benefits = const [],
		this.contracts = const []
	});
}
