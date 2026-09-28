import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/biometric_auth_messages.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class AuthenticateWithBiometricsUseCase extends UseCase<bool, BiometricAuthMessages> {
	final BiometricAuthRepository _repository;

	AuthenticateWithBiometricsUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(BiometricAuthMessages params) async {
		try {
			final bool authenticated = await _repository.authenticate(params);

			return Right(authenticated);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
