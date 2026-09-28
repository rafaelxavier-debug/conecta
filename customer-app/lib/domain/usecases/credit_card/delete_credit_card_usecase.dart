import 'package:dartz/dartz.dart';

import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class DeleteCreditCardParams {
	final String cardId;

	const DeleteCreditCardParams({
		required this.cardId
	});
}

class DeleteCreditCardUseCase extends UseCase<void, DeleteCreditCardParams> {
	final CreditCardRepository _repository;

	DeleteCreditCardUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(DeleteCreditCardParams params) async {
		try {
			final bool isDeleted = await _repository.deleteCreditCard(params.cardId);

			return Right(isDeleted);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
