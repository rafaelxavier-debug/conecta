import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/equipment/equipment_type.dart';
import 'package:aride/domain/repositories/equipment_models_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetEquipmentTypesUseCase extends UseCase<List<EquipmentType>, NoParams> {
	final EquipmentModelsRepository _repository;

	GetEquipmentTypesUseCase(this._repository);

	@override
	Future<Either<Failure, List<EquipmentType>>> run(NoParams noParams) async {
		try {
			final List<EquipmentType> equipments = _repository.getTypes();

			return Right(equipments);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
