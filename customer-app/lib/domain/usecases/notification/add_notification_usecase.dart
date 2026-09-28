import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class AddNotificationParams {
	final NotificationData notification;

	const AddNotificationParams({
		required this.notification
	});
}

class AddNotificationUseCase extends UseCase<void, AddNotificationParams> {
	final NotificationRepository _repository;

	AddNotificationUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(AddNotificationParams params) async {
		try {
			await _repository.addNotification(params.notification);

			return const Right(null);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
