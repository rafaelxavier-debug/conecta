import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/onboarding_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetOnboardingStatusUseCase extends UseCase<bool, NoParams> {
	final OnboardingRepository _repository;

	GetOnboardingStatusUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(NoParams params) async {
		try {
			final bool isOnboardingCompleted = await _repository.isOnboardingCompleted();

			return Right(isOnboardingCompleted);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
