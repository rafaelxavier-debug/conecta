import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';

import 'package:aride/domain/repositories/user_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class SaveDeviceTokenParams {
	final String token;

	SaveDeviceTokenParams({
		required this.token
	});
}

class SaveDeviceTokenUseCase implements UseCase<void, SaveDeviceTokenParams> {
	final UserRepository _repository;

	SaveDeviceTokenUseCase(this._repository);

	@override
	Future<Either<Failure, void>> run(SaveDeviceTokenParams params) async {
		try {
			await _repository.registerDeviceToken(params.token);

			return const Right(null);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
