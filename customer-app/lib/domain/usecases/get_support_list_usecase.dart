import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/entities/support/support.dart';
import 'package:aride/domain/repositories/support_repository.dart';

class GetSupportListUseCase extends UseCase<List<Support>, NoParams> {
	final SupportRepository _repository;

	GetSupportListUseCase(this._repository);

	@override
	Future<Either<Failure, List<Support>>> run(NoParams noParams) async {
		try {
			final List<Support> supportList = await _repository.getSupportList();

			return Right(supportList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
