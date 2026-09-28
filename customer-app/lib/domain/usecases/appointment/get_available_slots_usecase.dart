import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/usecases/appointment/get_available_slots_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetAvailableSlotsUseCase
	extends UseCase<List<AvailableSlot>, GetAvailableSlotsParams> {
	final AppointmentRepository _repository;

	GetAvailableSlotsUseCase(this._repository);

	@override
	Future<Either<Failure, List<AvailableSlot>>> run(
		GetAvailableSlotsParams params
	) async {
		try {
			final List<AvailableSlot> slots = await _repository.getAvailableSlots(
				store: params.store,
				date: params.date
			);
			return Right(slots);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
