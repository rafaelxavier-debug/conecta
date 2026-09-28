import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class DisableRememberMeUseCase extends UseCase<Unit, NoParams> {
	final AuthRepository _repository;

	DisableRememberMeUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(NoParams params) async {
		try {
			final Unit result = await _repository.disableRememberMe();
			
			return Right(result);
		} catch (e) {
			return Left(ErrorHandler.handle(e));
		}
	}
}
