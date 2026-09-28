import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';
import 'package:aride/domain/usecases/quote/get_quote_details_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetQuoteDetailsUseCase
	extends UseCase<ServiceQuote, GetQuoteDetailsParams> {
	final ServiceQuoteRepository _repository;

	GetQuoteDetailsUseCase(this._repository);

	@override
	Future<Either<Failure, ServiceQuote>> run(GetQuoteDetailsParams params) async {
		try {
			final ServiceQuote quote = await _repository.getQuote(params.quoteId);

			return Right(quote);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
