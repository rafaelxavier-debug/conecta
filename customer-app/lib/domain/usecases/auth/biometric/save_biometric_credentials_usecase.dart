import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/biometric_credentials.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class SaveBiometricCredentialsUseCase extends UseCase<Unit, BiometricCredentials> {
	final BiometricAuthRepository _repository;

	SaveBiometricCredentialsUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(BiometricCredentials params) async {
		try {
			final Unit result = await _repository.saveCredentials(params);

			return Right(result);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
