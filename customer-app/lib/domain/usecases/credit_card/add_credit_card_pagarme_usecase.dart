import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/credit_card/credit_card_added.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class AddCreditCardOnPagarMeParams {
	final String number,
		holderName,
		expMonth,
		expYear,
		cvv,
		appId;

	const AddCreditCardOnPagarMeParams({
		required this.number,
		required this.holderName,
		required this.expMonth,
		required this.expYear,
		required this.cvv,
		required this.appId
	});
}

class AddCreditCardPagarMeUseCase extends UseCase<void, AddCreditCardOnPagarMeParams> {
	final CreditCardRepository _repository;

	AddCreditCardPagarMeUseCase(this._repository);

	@override
	Future<Either<Failure, CreditCardAdded>> run(AddCreditCardOnPagarMeParams params) async {
		try {
			final CreditCardAdded result = await _repository.addCreditCard(
				params.appId,
				{
					'type': 'card',
					'card': {
						'number': params.number,
						'holder_name': params.holderName,
						'exp_month': params.expMonth,
						'exp_year': params.expYear,
						'cvv': params.cvv
					}
				}
			);

			return Right(result);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
