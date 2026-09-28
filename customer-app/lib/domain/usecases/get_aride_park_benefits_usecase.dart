import 'package:dartz/dartz.dart';

import 'package:aride/domain/entities/aride_park_benefits.dart';
import 'package:aride/domain/repositories/aride_park_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class GetArideParkBenefitsUseCase extends UseCase<List<ArideParkBenefits>, NoParams> {
	final ArideParkRepository _repository;

	GetArideParkBenefitsUseCase(this._repository);

	@override
	Future<Either<Failure, List<ArideParkBenefits>>> run(NoParams noParams) async {
		try {
			final List<ArideParkBenefits> arideParkBenefitsList = 
				await _repository.getArikeParkBenefictsList();

			return Right(arideParkBenefitsList);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
