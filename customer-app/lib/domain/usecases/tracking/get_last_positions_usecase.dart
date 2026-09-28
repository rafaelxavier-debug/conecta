import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetLastPositionsUseCase extends UseCase<List<TrackingPositionItem>, NoParams> {
	final TrackingRepository _repository;

	GetLastPositionsUseCase(this._repository);

	@override
	Future<Either<Failure, List<TrackingPositionItem>>> run(NoParams params) async {
		try {
			final List<TrackingPositionItem> positions = await _repository.getLastPositions();

			return Right(positions);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
