import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/data/models/request/disable_anchor_request.dart';

import 'package:aride/domain/repositories/rule_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class DisableAnchorParams {
	final String unitTrackerIntegrationCode;
	final int typeUnitTracker, trackerOrder;

	const DisableAnchorParams({
		required this.unitTrackerIntegrationCode,
		required this.typeUnitTracker,
		required this.trackerOrder
	});
}

class DisableAnchorUseCase extends UseCase<bool, DisableAnchorParams> {
	final RuleRepository _repository;

	DisableAnchorUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(DisableAnchorParams params) async {
		try {
			final bool disabled = await _repository.disableAnchor(
				DisableAnchorRequest(
					unitTrackerIntegrationCode: params.unitTrackerIntegrationCode,
					typeUnitTracker: params.typeUnitTracker,
					trackerOrder: params.trackerOrder
				)
			);

			return Right(disabled);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
