import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/notification_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class ClearAllNotificationsUseCase extends UseCase<void, NoParams> {
	final NotificationRepository _repository;

	ClearAllNotificationsUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(NoParams params) async {
		try {
			await _repository.clearAll();

			return const Right(null);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
