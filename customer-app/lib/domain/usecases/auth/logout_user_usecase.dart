import 'package:dartz/dartz.dart';

import 'package:aride/domain/usecases/usecase.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/repositories/vehicle_repository.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/error_handler.dart';

class LogoutUserUseCase extends UseCase<Unit, NoParams> {
	final AuthRepository authRepository;
	final VehicleRepository vehicleRepository;

	LogoutUserUseCase({
		required this.authRepository,
		required this.vehicleRepository
	});

	@override
	Future<Either<Failure, Unit>> run(NoParams params) async {
		try {
			final Unit response = await authRepository.logout();

			await vehicleRepository.clearCache();

			return Right(response);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
