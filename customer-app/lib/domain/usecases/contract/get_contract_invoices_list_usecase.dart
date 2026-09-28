import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/repositories/payment_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class ContractInvoicesListParams {
	final String contractHash;

	const ContractInvoicesListParams({
		required this.contractHash
	});
}

class GetContractInvoicesListUsecase extends UseCase<List<ContractInvoice>, ContractInvoicesListParams> {
	final PaymentRepository _repository;

	GetContractInvoicesListUsecase(this._repository);

	@override
	Future<Either<Failure, List<ContractInvoice>>> run(
		ContractInvoicesListParams params
	) async {
		try {
			final List<ContractInvoice> invoicesList = await _repository.getListContractInvoices(
				params.contractHash
			);

			return Right(invoicesList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
