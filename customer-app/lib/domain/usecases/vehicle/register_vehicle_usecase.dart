import 'package:dartz/dartz.dart';

import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class RegisterVehicleParams {
	final int typeId;
	final double price;
	final String modelId, chassiNumber, yearOfManufacture,
		batteryModel, batterySerialNumber, name;
	final String? documentId, shoppingStoreId;

	const RegisterVehicleParams({
		required this.typeId,
		required this.price,
		required this.modelId,
		required this.chassiNumber,
		required this.yearOfManufacture,
		required this.batteryModel,
		required this.batterySerialNumber,
		required this.name,
		this.documentId,
		this.shoppingStoreId,
	});
}

class RegisterVehicleUseCase extends UseCase<Unit, RegisterVehicleParams> {
	final VehicleRepository _repository;

	RegisterVehicleUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(RegisterVehicleParams params) async {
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
				if (params.documentId?.isNotEmpty ?? false) 'document_id': params.documentId,
				if (params.shoppingStoreId?.isNotEmpty ?? false)
					'shopping_store_id': params.shoppingStoreId,
			};
			final Unit vehicle = await _repository.register(vehicleData);

			await _repository.clearCache();

			return Right(vehicle);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
