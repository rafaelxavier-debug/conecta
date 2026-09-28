import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class SetContractCardParams {
	final String contractHash, cardId;

	const SetContractCardParams({
		required this.contractHash,
		required this.cardId
	});
}

class SetContractCardUseCase extends UseCase<Contract, SetContractCardParams> {
	final ContractsRepository _repository;

	SetContractCardUseCase(this._repository);

	@override
	Future<Either<Failure, Contract>> run(SetContractCardParams params) async {
		try {
			final Contract updated = await _repository.setContractCard(
				contractHash: params.contractHash,
				cardId: params.cardId
			);

			return Right(updated);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
