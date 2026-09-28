import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/term_of_use.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/terms_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetGeneralTermUseCase extends UseCase<TermOfUser, NoParams> {
	final TermsRepository _repository;

	GetGeneralTermUseCase(this._repository);

	@override
	Future<Either<Failure, TermOfUser>> run(NoParams params) async {
		try {
			final TermOfUser term = await _repository.getGeneralTerm();

			return Right(term);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
