import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class HasBiometricCredentialsUseCase extends UseCase<bool, NoParams> {
	final BiometricAuthRepository _repository;

	HasBiometricCredentialsUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(NoParams params) async {
		try {
			final bool hasCredentials = await _repository.hasCredentials();

			return Right(hasCredentials);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
