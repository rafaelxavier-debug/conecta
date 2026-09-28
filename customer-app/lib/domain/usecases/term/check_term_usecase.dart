import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/terms_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class CheckTermStatusParams {
	final int termId, version;

	CheckTermStatusParams({
		required this.termId,
		required this.version
	});
}

class CheckTermUseCase extends UseCase<bool, CheckTermStatusParams> {
	final TermsRepository _repository;

	CheckTermUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(CheckTermStatusParams params) async {
		try {
			final bool isAccepted = await _repository.checkAcceptance(
				params.termId, 
				params.version
			);

			return Right(isAccepted);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
