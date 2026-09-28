import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/service_order_details.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';
import 'package:aride/domain/usecases/history/get_service_order_details_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetServiceOrderDetailsUseCase
	extends UseCase<ServiceOrderDetails, GetServiceOrderDetailsParams> {
	final ServiceHistoryRepository _repository;

	GetServiceOrderDetailsUseCase(this._repository);

	@override
	Future<Either<Failure, ServiceOrderDetails>> run(
		GetServiceOrderDetailsParams params
	) async {
		try {
			final ServiceOrderDetails details =
				await _repository.getServiceOrder(params.serviceOrderId);

			return Right(details);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
