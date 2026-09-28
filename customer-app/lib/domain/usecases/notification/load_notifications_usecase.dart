import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class LoadNotificationsUseCase extends UseCase<List<NotificationData>, NoParams> {
	final NotificationRepository _repository;

	LoadNotificationsUseCase(this._repository);

	@override
	Future<Either<Failure, List<NotificationData>>> run(NoParams params) async {
		try {
			final List<NotificationData> notifications = await _repository.loadNotifications();

			return Right(notifications);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
