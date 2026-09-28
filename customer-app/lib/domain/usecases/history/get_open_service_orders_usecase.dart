import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetOpenServiceOrdersUseCase
	extends UseCase<List<ServiceHistoryItem>, NoParams> {
	final ServiceHistoryRepository _repository;

	GetOpenServiceOrdersUseCase(this._repository);

	@override
	Future<Either<Failure, List<ServiceHistoryItem>>> run(NoParams noParams) async {
		try {
			final List<ServiceHistoryItem> items =
				await _repository.getOpenServiceOrders();

			return Right(items);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
