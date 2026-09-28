import 'package:flutter/material.dart';

class BannerProgressSegment extends StatelessWidget {
	final bool isComplete;
	final double progress;

	const BannerProgressSegment({
		super.key,
		required this.isComplete,
		required this.progress,
	});

	@override
	Widget build(BuildContext context) {
		return ClipRRect(
			borderRadius: BorderRadius.circular(2),
			child: Stack(
				children: [
					Container(
						height: 3,
						color: Colors.white.withValues(alpha: 0.4),
					),

					FractionallySizedBox(
						widthFactor: isComplete ? 1.0 : progress,
						child: Container(height: 3, color: Colors.white),
					),
				],
			),
		);
	}
}
