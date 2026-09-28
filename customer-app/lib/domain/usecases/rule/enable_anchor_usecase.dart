import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/data/models/request/enable_anchor_request.dart';

import 'package:aride/domain/repositories/rule_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class EnableAnchorParams {
	final String unitTrackerIntegrationCode;
	final int tolerance, typeUnitTracker, trackerOrder;

	const EnableAnchorParams({
		required this.unitTrackerIntegrationCode,
		required this.tolerance,
		required this.typeUnitTracker,
		required this.trackerOrder
	});
}

class EnableAnchorUseCase extends UseCase<bool, EnableAnchorParams> {
	final RuleRepository _repository;

	EnableAnchorUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(EnableAnchorParams params) async {
		try {
			final bool enabled = await _repository.enableAnchor(
				EnableAnchorRequest(
					unitTrackerIntegrationCode: params.unitTrackerIntegrationCode,
					tolerance: params.tolerance,
					typeUnitTracker: params.typeUnitTracker,
					trackerOrder: params.trackerOrder
				)
			);

			return Right(enabled);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
