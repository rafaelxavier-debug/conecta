import 'package:dartz/dartz.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/entities/notification_data.dart';
import 'package:aride/app/service/notification_helper.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class SaveNotificationParams {
	final RemoteMessage message;

	const SaveNotificationParams({
		required this.message
	});
}

class SaveNotificationUseCase extends UseCase<void, SaveNotificationParams> {
	final NotificationRepository _repository;

	SaveNotificationUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(SaveNotificationParams params) async {
		try {
			final NotificationData notificationData = NotificationHelper.fromRemoteMessage(
				params.message
			);

			await _repository.addNotification(notificationData);

			return const Right(null);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
