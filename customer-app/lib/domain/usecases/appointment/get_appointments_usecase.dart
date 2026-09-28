import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetAppointmentsUseCase extends UseCase<List<ServiceAppointment>, NoParams> {
	final AppointmentRepository _repository;

	GetAppointmentsUseCase(this._repository);

	@override
	Future<Either<Failure, List<ServiceAppointment>>> run(NoParams noParams) async {
		try {
			final List<ServiceAppointment> appointments =
				await _repository.getAppointments();

			return Right(appointments);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
