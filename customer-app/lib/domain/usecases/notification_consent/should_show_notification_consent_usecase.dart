import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_consent_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class ShouldShowNotificationConsentUseCase extends UseCase<bool, String> {
	final NotificationConsentRepository _repository;

	ShouldShowNotificationConsentUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(String userId) async {
		try {
			final bool hasBeenShown =
				await _repository.hasNotificationConsentBeenShown(userId);

			return Right(!hasBeenShown);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
