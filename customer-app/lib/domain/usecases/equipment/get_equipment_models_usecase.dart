import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/repositories/equipment_models_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class EquipmentModelsParams {
	final int? typeId;

	const EquipmentModelsParams({
		required this.typeId
	});
}

class GetEquipmentModelsUseCase extends UseCase<List<EquipmentModel>, EquipmentModelsParams> {
	final EquipmentModelsRepository _repository;

	GetEquipmentModelsUseCase(this._repository);

	@override
	Future<Either<Failure, List<EquipmentModel>>> run(EquipmentModelsParams params) async {
		try {
			final List<EquipmentModel> equipments = await _repository.getModels(
				params.typeId
			);

			return Right(equipments);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
