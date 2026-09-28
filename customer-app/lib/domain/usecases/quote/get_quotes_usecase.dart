import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetQuotesUseCase extends UseCase<List<ServiceQuote>, NoParams> {
	final ServiceQuoteRepository _repository;

	GetQuotesUseCase(this._repository);

	@override
	Future<Either<Failure, List<ServiceQuote>>> run(NoParams noParams) async {
		try {
			final List<ServiceQuote> quotes = await _repository.getQuotes();

			return Right(quotes);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
