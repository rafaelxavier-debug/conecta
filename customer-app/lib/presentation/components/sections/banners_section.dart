import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/marketing/marketing_banner.dart';
import 'package:aride/presentation/components/banners/banner_carousel_widget.dart';
import 'package:aride/presentation/components/banners/banner_skeleton_widget.dart';
import 'package:aride/presentation/components/banners/banners_viewmodel.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class BannersSection extends StatelessWidget {
	final String placement;

	const BannersSection({super.key, required this.placement});

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<BannersViewModel>.reactive(
			viewModelBuilder: () => BannersViewModel(placement: placement),
			builder: (context, model, child) {
				final AppState<List<MarketingBanner>> state = model.bannersState.value;

				if (state.isLoading || state.isInitial) {
					return Column(
						children: [
							const BannerSkeletonWidget(),

							SpacerHeights.h24,
						],
					);
				}

				if (!state.isSuccess) return const SizedBox.shrink();

				final List<MarketingBanner>? banners = state.data;
				if (banners == null || banners.isEmpty) return const SizedBox.shrink();

				return Column(
					children: [
						BannerCarouselWidget(
							banners: banners,
							onBannerTapped: model.onBannerTapped,
						),
						
						SpacerHeights.h24,
					],
				);
			},
		);
	}
}
