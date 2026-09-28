import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/entities/term.dart';
import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/terms_repository.dart';

class GetTermsUseCase extends UseCase<List<Term>, int> {
	final TermsRepository _repository;

	GetTermsUseCase(this._repository);

	@override
	Future<Either<Failure, List<Term>>> run(int equipmentType) async {
		try {
			final List<Term> terms = await _repository.getOrganizationTerms(equipmentType);
			
			return Right(terms);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
