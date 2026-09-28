import 'package:aride/domain/entities/address.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/usecases/usecase.dart';

class SaveCreditCardParams {
	final String cardToken;
	final Address? address;

	const SaveCreditCardParams({
		required this.cardToken,
		required this.address,
	});
}

class SaveCreditCardUseCase extends UseCase<void, SaveCreditCardParams> {
	final CreditCardRepository _repository;

	SaveCreditCardUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(SaveCreditCardParams params) async {
		try {
			await _repository.saveCard(
				cardToken: params.cardToken,
				address: params.address,
			);

			return const Right(unit);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
