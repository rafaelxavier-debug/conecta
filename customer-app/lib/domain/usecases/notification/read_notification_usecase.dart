import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class ReadNotificationParams {
	final String notificationId;

	const ReadNotificationParams({
		required this.notificationId
	});
}

class ReadNotificationUseCase extends UseCase<void, ReadNotificationParams> {
	final NotificationRepository _repository;

	ReadNotificationUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(ReadNotificationParams params) async {
		try {
			final List<NotificationData> notifications = await _repository.loadNotifications();

			await _repository.markAsRead(notifications, params.notificationId);

			return const Right(null);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
