import 'package:dartz/dartz.dart';

import 'package:aride/core/errors/error_handler.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/domain/entities/marketing/marketing_banner.dart';
import 'package:aride/domain/repositories/banner_repository.dart';
import 'package:aride/domain/usecases/usecase.dart';

class BannerParams {
	final String placement;

	const BannerParams({required this.placement});
}

class GetBannersUseCase extends UseCase<List<MarketingBanner>, BannerParams> {
	final BannerRepository _repository;

	GetBannersUseCase(this._repository);

	@override
	Future<Either<Failure, List<MarketingBanner>>> run(BannerParams params) async {
		try {
			final banners = await _repository.getBanners(
				placement: params.placement,
			);

			return Right(banners);
		} catch (error) {
			return Left(ErrorHandler.handle(error));
		}
	}
}
