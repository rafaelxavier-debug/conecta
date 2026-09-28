import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class CanAuthenticateWithBiometricsUseCase extends UseCase<bool, NoParams> {
	final BiometricAuthRepository _repository;

	CanAuthenticateWithBiometricsUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(NoParams params) async {
		try {
			final bool canAuthenticate = await _repository.canAuthenticate();

			return Right(canAuthenticate);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
