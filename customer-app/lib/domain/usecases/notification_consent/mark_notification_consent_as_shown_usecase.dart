import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_consent_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class MarkNotificationConsentAsShownUseCase extends UseCase<bool, String> {
	final NotificationConsentRepository _repository;

	MarkNotificationConsentAsShownUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(String userId) async {
		try {
			final bool result =
				await _repository.markNotificationConsentAsShown(userId);

			return Right(result);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
