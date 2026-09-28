import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/store_service.dart';
import 'package:aride/domain/repositories/oficina_store_repository.dart';
import 'package:aride/domain/usecases/schedule_service/get_store_services_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetStoreServicesUseCase
	extends UseCase<List<StoreService>, GetStoreServicesParams> {
	final OficinaStoreRepository _repository;

	GetStoreServicesUseCase(this._repository);

	@override
	Future<Either<Failure, List<StoreService>>> run(
		GetStoreServicesParams params
	) async {
		try {
			final List<StoreService> services =
				await _repository.getStoreServices(params.storeId);

			return Right(services);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
