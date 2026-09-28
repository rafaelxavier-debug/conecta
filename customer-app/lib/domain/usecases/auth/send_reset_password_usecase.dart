import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/auth_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failures/password_reset_failure.dart';

class SendResetPasswordParams {
	final String email;

	const SendResetPasswordParams({
		required this.email
	});
}

class SendResetPasswordUseCase extends UseCase<bool, SendResetPasswordParams> {
	final AuthRepository _repository;

	SendResetPasswordUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(SendResetPasswordParams params) async {
		try {
			final bool isSent = await _repository.sendResetPassword(params.email);

			if (!isSent) {
				throw PasswordResetFailure();
			}

			return Right(isSent);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
