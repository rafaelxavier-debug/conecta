import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract_product.dart';

abstract class ContractsRepository {
	Future<List<Contract>> getMyContractsListByVehicle(String vehicleId);
	Future<Contract> getMyContractByHashId(String contractHashId);
	Future<Contract> setContractCard({
		required String contractHash,
		required String cardId,
	});
	Future<List<Contract>> getMyContractsList();
	Future<List<ContractProduct>> getContractProducts(String contractHashId);
}
