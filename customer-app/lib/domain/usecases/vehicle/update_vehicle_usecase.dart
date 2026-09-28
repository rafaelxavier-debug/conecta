import 'package:dartz/dartz.dart';

import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class UpdateVehicleParams {
	final int typeId, yearOfManufacture;
	final double price;
	final String vehicleId, modelId, chassiNumber,
		batteryModel, batterySerialNumber, name;

	const UpdateVehicleParams({
		required this.typeId,
		required this.yearOfManufacture,
		required this.price,
		required this.vehicleId,
		required this.modelId,
		required this.chassiNumber,
		required this.batteryModel,
		required this.batterySerialNumber,
		required this.name
	});
}

class UpdateVehicleUseCase extends UseCase<Unit, UpdateVehicleParams> {
	final VehicleRepository _repository;

	UpdateVehicleUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(UpdateVehicleParams params) async {
		try {
			final Map<String, dynamic> vehicleData = {
				'equipment_type_id': params.typeId,
				'model_id': params.modelId,
				'chassi_number': params.chassiNumber,
				'year_of_manufacture': params.yearOfManufacture,
				'price': params.price,
				'battery_model': params.batteryModel,
				'battery_serial_number': params.batterySerialNumber,
				'name': params.name,
			};

			final Unit vehicle = await _repository.update(
				params.vehicleId,
				vehicleData
			);

			await _repository.clearCache();

			return Right(vehicle);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
