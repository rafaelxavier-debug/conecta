import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/usecases/appointment/submit_schedule_service_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class SubmitScheduleServiceUseCase
	extends UseCase<void, SubmitScheduleServiceParams> {
	final AppointmentRepository _repository;

	SubmitScheduleServiceUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(
		SubmitScheduleServiceParams params
	) async {
		try {
			await _repository.submitScheduleService(
				request: params.request
			);

			return const Right(null);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
