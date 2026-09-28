import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/terms_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class AcceptTermUseCase extends UseCase<Unit, int> {
	final TermsRepository _repository;

	AcceptTermUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(int termId) async {
		try {
			final Unit result = await _repository.acceptTerm(termId);

			return Right(result);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
