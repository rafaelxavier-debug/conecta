import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/repositories/service_type_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetOtherServiceTypesUseCase extends UseCase<List<ServiceType>, NoParams> {
	final ServiceTypeRepository _repository;

	GetOtherServiceTypesUseCase(this._repository);

	@override
	Future<Either<Failure, List<ServiceType>>> run(NoParams params) async {
		try {
			final List<ServiceType> types = await _repository.getOtherServiceTypes();
			return Right(types);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);
			return Left(failure);
		}
	}
}
