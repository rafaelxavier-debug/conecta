import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/biometric_credentials.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetBiometricCredentialsUseCase extends UseCase<BiometricCredentials?, NoParams> {
	final BiometricAuthRepository _repository;

	GetBiometricCredentialsUseCase(this._repository);

	@override
	Future<Either<Failure, BiometricCredentials?>> run(NoParams params) async {
		try {
			final BiometricCredentials? credentials = await _repository.getCredentials();

			return Right(credentials);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
