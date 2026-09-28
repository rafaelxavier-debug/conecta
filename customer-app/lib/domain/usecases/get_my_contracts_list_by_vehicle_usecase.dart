import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetMyContractsListByVehicleParams {
	final String serialNumber;

	const GetMyContractsListByVehicleParams({
		required this.serialNumber
	});
}

class GetMyContractsListByVehicleUseCase extends UseCase<List<Contract>, GetMyContractsListByVehicleParams> {
	final ContractsRepository _repository;

	GetMyContractsListByVehicleUseCase(this._repository);

	@override
	Future<Either<Failure, List<Contract>>> run(GetMyContractsListByVehicleParams params) async {
		try {
			final List<Contract> contractsList = 
				await _repository.getMyContractsListByVehicle(params.serialNumber);

			return Right(contractsList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
