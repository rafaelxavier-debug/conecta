import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class ClearBiometricCredentialsUseCase extends UseCase<Unit, NoParams> {
	final BiometricAuthRepository _repository;

	ClearBiometricCredentialsUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(NoParams params) async {
		try {
			final Unit result = await _repository.clearCredentials();

			return Right(result);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
