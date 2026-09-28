import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/repositories/clubs_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetBenefitsListUseCase extends UseCase<List<Benefits>, NoParams> {
	final ClubsRepository _repository;

	GetBenefitsListUseCase(this._repository);

	@override
	Future<Either<Failure, List<Benefits>>> run(NoParams noParams) async {
		try {
			final List<Benefits> benefitsList = await _repository.getBenefits();

			return Right(benefitsList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
