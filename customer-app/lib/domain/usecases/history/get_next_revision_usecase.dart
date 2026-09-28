import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/next_revision.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';
import 'package:aride/domain/usecases/history/get_next_revision_params.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetNextRevisionUseCase extends UseCase<NextRevision, GetNextRevisionParams> {
	final ServiceHistoryRepository _repository;

	GetNextRevisionUseCase(this._repository);

	@override
	Future<Either<Failure, NextRevision>> run(GetNextRevisionParams params) async {
		try {
			final NextRevision revision =
				await _repository.getNextRevision(params.vehicleRef);

			return Right(revision);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
