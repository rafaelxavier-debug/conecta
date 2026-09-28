import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';
import 'package:aride/domain/usecases/quote/decide_quote_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class DecideQuoteUseCase extends UseCase<ServiceQuote, DecideQuoteParams> {
	final ServiceQuoteRepository _repository;

	DecideQuoteUseCase(this._repository);

	@override
	Future<Either<Failure, ServiceQuote>> run(DecideQuoteParams params) async {
		try {
			final ServiceQuote quote = await _repository.decide(
				quoteId: params.quoteId,
				decision: params.decision
			);

			return Right(quote);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
