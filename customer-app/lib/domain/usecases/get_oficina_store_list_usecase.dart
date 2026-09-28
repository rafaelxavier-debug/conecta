import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/repositories/oficina_store_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/usecases/usecase.dart';

class GetOficinaStoreListUseCase extends UseCase<List<Store>, NoParams> {
	final OficinaStoreRepository _repository;

	GetOficinaStoreListUseCase(this._repository);

	@override
	Future<Either<Failure, List<Store>>> run(NoParams noParams) async {
		try {
			final List<Store> stores = await _repository.getOficinaStores();

			return Right(stores);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
