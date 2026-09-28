import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetSessionUseCase extends UseCase<AuthTokens?, NoParams> {
	final AuthRepository _repository;

	GetSessionUseCase(this._repository);

	@override
	Future<Either<Failure, AuthTokens?>> run(NoParams params) async {
		try {
			final AuthTokens? tokens = await _repository.getTokens();

			return Right(tokens);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
