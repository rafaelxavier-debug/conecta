import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/data/models/request/get_address_positions_request.dart';
import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetAddressPositionsUseCase extends UseCase<List<PositionAddress>, List<GetAddressPositionRequest>> {
	final TrackingRepository _repository;

	GetAddressPositionsUseCase(this._repository);

	@override
	Future<Either<Failure, List<PositionAddress>>> run(
		List<GetAddressPositionRequest> params
	) async {
		try {
			return Right(await _repository.getAddressPositions(params));
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
