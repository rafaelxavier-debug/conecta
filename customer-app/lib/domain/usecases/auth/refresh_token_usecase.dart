import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/data/mappers/auth_mapper.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failures/no_session_failure.dart';

class RefreshTokenUseCase extends UseCase<AuthSession, NoParams> {
	final AuthRepository _repository;

	RefreshTokenUseCase(this._repository);

	@override
	Future<Either<Failure, AuthSession>> run(NoParams params) async {
		try {
			final AuthTokens? authTokens = await _repository.getTokens();
			if (authTokens == null) {
				throw NoSessionFailure('No session tokens found');
			}

			final AuthSession authSession = await _repository.refreshToken(
				authTokens.refreshToken
			);

			final AuthTokens tokens = AuthMapper.toTokens(authSession);

			await _repository.saveTokens(tokens);

			return Right(authSession);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
