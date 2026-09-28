import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetRememberMeUseCase extends UseCase<bool, NoParams> {
	final AuthRepository _repository;

	GetRememberMeUseCase(this._repository);

	@override
	Future<Either<Failure, bool>> run(NoParams params) async {
		try {
			final bool result = await _repository.getRememberMe();
			
			return Right(result);
		} catch (e) {
			return Left(ErrorHandler.handle(e));
		}
	}
}
