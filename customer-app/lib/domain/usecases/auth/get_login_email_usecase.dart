import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetLoginEmailUseCase extends UseCase<String?, NoParams> {
	final AuthRepository _repository;

	GetLoginEmailUseCase(this._repository);

	@override
	Future<Either<Failure, String?>> run(NoParams params) async {
		try {
			final String? email = await _repository.getLastLoginEmail();
			
			return Right(email);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);
			
			return Left(failure);
		}
	}
}
