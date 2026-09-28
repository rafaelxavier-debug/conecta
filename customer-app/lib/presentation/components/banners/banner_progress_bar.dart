import 'package:flutter/material.dart';

import 'package:aride/presentation/components/banners/banner_progress_segment.dart';

class BannerProgressBar extends StatelessWidget {
	static const double _segmentWidth = 20;
	static const double _segmentGap = 4;

	final int count;
	final int currentIndex;
	final Animation<double> progress;

	const BannerProgressBar({
		super.key,
		required this.count,
		required this.currentIndex,
		required this.progress,
	});

	@override
	Widget build(BuildContext context) {
		return AnimatedBuilder(
			animation: progress,
			builder: (context, _) => Row(
				mainAxisAlignment: MainAxisAlignment.start,
				mainAxisSize: MainAxisSize.min,
				children: List.generate(count, (index) {
					final bool isComplete = index < currentIndex;
					final bool isCurrent = index == currentIndex;

					return Padding(
						padding: EdgeInsets.only(right: index < count - 1 ? _segmentGap : 0),
						child: SizedBox(
							width: _segmentWidth,
							child: BannerProgressSegment(
								isComplete: isComplete,
								progress: isCurrent ? progress.value : 0,
							),
						),
					);
				}),
			),
		);
	}
}
