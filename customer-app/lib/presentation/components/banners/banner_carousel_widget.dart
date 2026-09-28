import 'package:flutter/material.dart';

import 'package:aride/domain/entities/marketing/marketing_banner.dart';
import 'package:aride/presentation/components/banners/banner_card_widget.dart';
import 'package:aride/presentation/components/banners/banner_progress_bar.dart';

class BannerCarouselWidget extends StatefulWidget {
	final List<MarketingBanner> banners;
	final void Function(MarketingBanner) onBannerTapped;

	const BannerCarouselWidget({
		super.key,
		required this.banners,
		required this.onBannerTapped,
	});

	@override
	State<BannerCarouselWidget> createState() => _BannerCarouselWidgetState();
}

class _BannerCarouselWidgetState extends State<BannerCarouselWidget>
	with SingleTickerProviderStateMixin {
	static const Duration _bannerDuration = Duration(seconds: 5);

	late final PageController _pageController;
	late final AnimationController _progressController;
	int _currentPage = 0;

	@override
	void initState() {
		super.initState();
		_pageController = PageController();
		_progressController = AnimationController(
			vsync: this,
			duration: _bannerDuration,
		)..addStatusListener(_onAnimationStatus);
		_progressController.forward();
	}

	void _onAnimationStatus(AnimationStatus status) {
		if (status != AnimationStatus.completed || !mounted) return;
		if (widget.banners.length <= 1) return;

		final int next = (_currentPage + 1) % widget.banners.length;
		_pageController.animateToPage(
			next,
			duration: const Duration(milliseconds: 300),
			curve: Curves.easeInOut,
		);
	}

	void _onPageChanged(int page) {
		setState(() => _currentPage = page);
		_progressController.forward(from: 0);
	}

	@override
	void dispose() {
		_progressController.dispose();
		_pageController.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 16),
			child: ClipRRect(
				borderRadius: BorderRadius.circular(12),
				child: AspectRatio(
					aspectRatio: 16 / 7,
					child: Stack(
						children: [
							PageView.builder(
								controller: _pageController,
								onPageChanged: _onPageChanged,
								itemCount: widget.banners.length,
								itemBuilder: (context, index) => BannerCardWidget(
									banner: widget.banners[index],
									onTap: () => widget.onBannerTapped(widget.banners[index]),
								),
							),

							Positioned(
								bottom: 12,
								left: 12,
								right: 12,
								child: BannerProgressBar(
									count: widget.banners.length,
									currentIndex: _currentPage,
									progress: _progressController,
								),
							),
						],
					),
				),
			),
		);
	}
}
