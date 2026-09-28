import 'dart:async';
import 'dart:io';

import 'package:aride/domain/constants/marketing_constants.dart';
import 'package:dartz/dartz.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/di/injection.dart';
import 'package:aride/domain/entities/marketing/banner_event.dart';
import 'package:aride/domain/entities/marketing/marketing_banner.dart';
import 'package:aride/domain/usecases/banner/get_banners_usecase.dart';
import 'package:aride/domain/usecases/banner/post_banner_event_usecase.dart';
import 'package:aride/utils/launch_utils.dart';

class BannersViewModel extends FutureViewModel<void> {
	final String placement;

	final GetBannersUseCase _getBannersUseCase = getIt<GetBannersUseCase>();
	final PostBannerEventUseCase _postBannerEventUseCase = getIt<PostBannerEventUseCase>();

	final ReactiveValue<AppState<List<MarketingBanner>>> bannersState =
		ReactiveValue<AppState<List<MarketingBanner>>>(AppState.initial());

	BannersViewModel({required this.placement});

	@override
	Future<void> futureToRun() async {
		bannersState.value = AppState.loading();

		final Either<Failure, List<MarketingBanner>> result =
			await _getBannersUseCase.run(BannerParams(placement: placement));

		result.fold(
			(failure) => bannersState.value = AppState.error(failure),
			(banners) {
				bannersState.value = banners.isEmpty
					? AppState.empty()
					: AppState.success(banners);
			},
		);
	}

	void onBannerTapped(MarketingBanner banner) {
		unawaited(_postBannerEventUseCase.run(
			BannerEvent(
				bannerId: banner.id,
				type: MarketingConstants.eventClick,
				platform: Platform.isAndroid
							? MarketingConstants.platformAndroid
							: MarketingConstants.platformIos,
			),
		));

		if (banner.deepLink.isNotEmpty) {
			unawaited(LaunchUtils.openUrl(banner.deepLink));
		}
	}
}
