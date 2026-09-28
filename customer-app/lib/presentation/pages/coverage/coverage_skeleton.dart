import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/coverage/coverage_contract_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageSkeleton extends StatelessWidget {
	const CoverageSkeleton({super.key});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			physics: const ClampingScrollPhysics(),
			padding: const EdgeInsets.all(16),
			child: Skeletonizer.zone(
				effect: ShimmerEffect(
					baseColor: Colors.grey.shade300,
					highlightColor: Colors.grey.shade100,
					duration: const Duration(milliseconds: 1200),
				),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Bone(width: 140, height: 16, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h8,

						Bone(width: 100, height: 12, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h6,

						Bone(width: 160, height: 12, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h6,

						Bone(width: 200, height: 12, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h6,

						Bone(width: 120, height: 12, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h16,

						const Divider(height: 1, color: AppColors.inputBorder),

						SpacerHeights.h16,

						const CoverageContractSkeleton(),

						SpacerHeights.h24,

						Bone(width: 240, height: 14, borderRadius: BorderRadius.circular(8)),

						SpacerHeights.h16,

						...List.generate(3, (i) => _buildItemSkeleton()),
					],
				),
			),
		);
	}

	Widget _buildItemSkeleton() {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					mainAxisAlignment: MainAxisAlignment.spaceBetween,
					children: [
						Bone(width: 180, height: 16, borderRadius: BorderRadius.circular(8)),

						Bone(width: 14, height: 14, borderRadius: BorderRadius.circular(4)),
					],
				),

				SpacerHeights.h4,

				Bone(width: 260, height: 12, borderRadius: BorderRadius.circular(8)),

				SpacerHeights.h12,

				const Divider(height: 1, thickness: 1, color: AppColors.grey150),

				SpacerHeights.h12,
			],
		);
	}
}
