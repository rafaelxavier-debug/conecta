import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageContractSkeleton extends StatelessWidget {
	const CoverageContractSkeleton({super.key});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
			decoration: BoxDecoration(
				color: AppColors.background,
				borderRadius: BorderRadius.circular(12),
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Row(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						children: [
							Bone(
								width: 130,
								height: 14,
								borderRadius: BorderRadius.circular(8),
							),

							Bone(
								width: 56,
								height: 20,
								borderRadius: BorderRadius.circular(10),
							),
						],
					),

					SpacerHeights.h8,

					Row(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						children: [
							Bone(
								width: 150,
								height: 11,
								borderRadius: BorderRadius.circular(8),
							),

							Bone(
								width: 70,
								height: 11,
								borderRadius: BorderRadius.circular(8),
							),
						],
					),
				],
			),
		);
	}
}
