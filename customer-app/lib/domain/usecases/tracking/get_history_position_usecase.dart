import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/data/models/request/get_history_position_request.dart';

import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetHistoryPositionParams {
	final int trackedUnitType;
	final String trackedUnitIntegrationCode, startDatePosition, endDatePosition;

	const GetHistoryPositionParams({
		required this.trackedUnitType,
		required this.trackedUnitIntegrationCode,
		required this.startDatePosition,
		required this.endDatePosition
	});
}

class GetHistoryPositionUseCase extends UseCase<List<TrackingHistoryDay>, GetHistoryPositionParams> {
	final TrackingRepository _repository;

	GetHistoryPositionUseCase(this._repository);

	@override
	Future<Either<Failure, List<TrackingHistoryDay>>> run(GetHistoryPositionParams params) async {
		try {
			final List<TrackingHistoryDay> history = await _repository.getHistoryPosition(
				GetHistoryPositionRequest(
					trackedUnitType: params.trackedUnitType,
					trackedUnitIntegrationCode: params.trackedUnitIntegrationCode,
					startDatePosition: params.startDatePosition,
					endDatePosition: params.endDatePosition
				)
			);

			return Right(history);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
