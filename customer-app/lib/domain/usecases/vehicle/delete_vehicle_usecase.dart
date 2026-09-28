import 'package:dartz/dartz.dart';

import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class DeleteVehicleParams {
	final String vehicleId;

	const DeleteVehicleParams({
		required this.vehicleId
	});
}

class DeleteVehicleUseCase extends UseCase<Unit, DeleteVehicleParams> {
	final VehicleRepository _repository;

	DeleteVehicleUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(DeleteVehicleParams params) async {
		try {
			final Unit vehicle = await _repository.delete(params.vehicleId);

			await _repository.clearCache();

			return Right(vehicle);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
