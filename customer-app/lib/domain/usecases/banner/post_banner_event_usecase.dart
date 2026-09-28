import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/marketing/banner_event.dart';
import 'package:aride/domain/repositories/banner_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class PostBannerEventUseCase extends UseCase<Unit, BannerEvent> {
	final BannerRepository _repository;

	PostBannerEventUseCase(this._repository);

	@override
	Future<Either<Failure, Unit>> run(BannerEvent event) async {
		try {
			await _repository.postBannerEvent(event);
			
			return const Right(unit);

		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
