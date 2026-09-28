import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/invoices_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GeneratePixChargeParams {
	final String invoiceId;

	const GeneratePixChargeParams({
		required this.invoiceId
	});
}

class GeneratePixChargeUseCase extends UseCase<String, GeneratePixChargeParams> {
	final InvoicesRepository _repository;

	GeneratePixChargeUseCase(this._repository);

	@override
	Future<Either<Failure, String>> run(
		GeneratePixChargeParams params
	) async {
		try {
			final String qrCode = await _repository.generatePixCharge(
				params.invoiceId
			);
			
			return Right(qrCode);
		} catch (error) {
			
			return Left(ErrorHandler.handle(error));
		}
	}
}
