import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/credit_card/credit_card_info.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetCreditCardsListUseCase extends UseCase<List<CreditCardInfo>, NoParams> {
	final CreditCardRepository _repository;

	GetCreditCardsListUseCase(this._repository);

	@override
	Future<Either<Failure, List<CreditCardInfo>>> run(NoParams params) async {
		try {
			final List<CreditCardInfo> creditCardInfo = await _repository.getListCreditCards();

			return Right(creditCardInfo);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
