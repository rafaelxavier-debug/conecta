import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetVehiclesListUseCase extends UseCase<List<Vehicle>, NoParams> {
	final VehicleRepository _repository;

	GetVehiclesListUseCase(this._repository);

	@override
	Future<Either<Failure, List<Vehicle>>> run(NoParams noParams) async {
		try {
			final List<Vehicle> vehicle = await _repository.getList();

			return Right(vehicle);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
