import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/data/mappers/auth_mapper.dart';
import 'package:aride/domain/repositories/auth_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GenerateClientCredentialUseCase extends UseCase<AuthSession, NoParams> {
	final AuthRepository _repository;

	GenerateClientCredentialUseCase(this._repository);

	@override
	Future<Either<Failure, AuthSession>> run(NoParams params) async {
		try {
			final AuthSession authSession = await _repository.generateClientCredential();
			final AuthTokens tokens = AuthMapper.toTokens(
				authSession,
				isClientCredential: true
			);

			await _repository.saveTokens(tokens);

			return Right(authSession);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
