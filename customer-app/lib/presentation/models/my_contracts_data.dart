import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';

class MyContractsData {
	List<Vehicle> vehicles;
	List<Benefits> benefits;
	List<Contract> contracts;

	MyContractsData({
		required this.vehicles,
		required this.benefits,
		required this.contracts
	});
}
