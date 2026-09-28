import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BannerSkeletonWidget extends StatelessWidget {
	const BannerSkeletonWidget({super.key});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 16),
			child: Skeletonizer(
				enabled: true,
				child: AspectRatio(
					aspectRatio: 16 / 7,
					child: Bone(
						width: double.infinity,
						height: double.infinity,
						borderRadius: BorderRadius.circular(12),
					),
				),
			),
		);
	}
}
