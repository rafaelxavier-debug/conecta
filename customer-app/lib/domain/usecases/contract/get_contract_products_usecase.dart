import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetContractProductsParams {
	final String contractHashId;

	const GetContractProductsParams({
		required this.contractHashId
	});
}

class GetContractProductsUseCase
		extends UseCase<List<ContractProduct>, GetContractProductsParams> {
	final ContractsRepository _repository;

	GetContractProductsUseCase(this._repository);

	@override
	Future<Either<Failure, List<ContractProduct>>> run(
		GetContractProductsParams params,
	) async {
		try {
			final List<ContractProduct> products = await _repository
					.getContractProducts(params.contractHashId);

			return Right(products);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
