import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/usecases/appointment/cancel_appointment_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class CancelAppointmentUseCase extends UseCase<void, CancelAppointmentParams> {
	final AppointmentRepository _repository;

	CancelAppointmentUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(CancelAppointmentParams params) async {
		try {
			await _repository.cancelAppointment(params.appointmentId);

			return const Right(null);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
