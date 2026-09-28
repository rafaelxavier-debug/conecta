import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/data/mappers/auth_mapper.dart';
import 'package:aride/domain/repositories/auth_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class LoginUserParams {
	final String username, password;

	const LoginUserParams({
		required this.username,
		required this.password
	});
}

class LoginUserUseCase extends UseCase<AuthSession, LoginUserParams> {
	final AuthRepository _repository;

	LoginUserUseCase(this._repository);

	@override
	Future<Either<Failure, AuthSession>> run(LoginUserParams params) async {
		try {
			final AuthSession authSession = await _repository.login(
				params.username,
				params.password
			);
			final AuthTokens tokens = AuthMapper.toTokens(authSession);

			await _repository.saveTokens(tokens);
			await _repository.saveLoginEmail(params.username);

			return Right(authSession);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
