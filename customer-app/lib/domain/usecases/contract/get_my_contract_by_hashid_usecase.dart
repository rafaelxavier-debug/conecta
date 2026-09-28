import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetMyContractByHashIdParams {
	final String contractHashId;

	const GetMyContractByHashIdParams({
		required this.contractHashId
	});
}

class GetMyContractByHashIdUseCase extends UseCase<Contract, GetMyContractByHashIdParams> {
	final ContractsRepository _repository;

	GetMyContractByHashIdUseCase(this._repository);

	@override
	Future<Either<Failure, Contract>> run(GetMyContractByHashIdParams params) async {
		try {
			final Contract contract = await _repository.getMyContractByHashId(
				params.contractHashId
			);

			return Right(contract);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
