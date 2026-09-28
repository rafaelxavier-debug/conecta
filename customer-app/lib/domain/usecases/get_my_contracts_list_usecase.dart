import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetMyContractsListUseCase extends UseCase<List<Contract>, NoParams> {
	final ContractsRepository _repository;

	GetMyContractsListUseCase(this._repository);

	@override
	Future<Either<Failure, List<Contract>>> run(NoParams params) async {
		try {
			final List<Contract> contractsList = await _repository.getMyContractsList();

			return Right(contractsList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
