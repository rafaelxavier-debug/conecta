import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/usecases/appointment/respond_reschedule_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class RespondRescheduleUseCase extends UseCase<void, RespondRescheduleParams> {
	final AppointmentRepository _repository;

	RespondRescheduleUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(RespondRescheduleParams params) async {
		try {
			await _repository.respondReschedule(
				appointmentId: params.appointmentId,
				accept: params.accept
			);

			return const Right(null);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
