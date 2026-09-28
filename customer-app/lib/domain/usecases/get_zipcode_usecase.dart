// lib/domain/usecases/zipcode/get_zipcode_usecase.dart
import 'package:aride/domain/entities/zipcode_address.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/repositories/zipcode_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class GetZipCodeParams {
	final String zipcode;

	const GetZipCodeParams({
		required this.zipcode,
	});
}

class GetZipCodeUseCase extends UseCase<ZipCodeAddress, GetZipCodeParams> {
	final ZipCodeRepository _repository;

	GetZipCodeUseCase(this._repository);

	@override
	Future<Either<Failure, ZipCodeAddress>> run(GetZipCodeParams params) async {
		try {
			final ZipCodeAddress result = await _repository.getZipCode(params.zipcode);

			return Right(result);
		} catch (error) {
			final Failure failure = ErrorHandler.handle(error);

			return Left(failure);
		}
	}
}
