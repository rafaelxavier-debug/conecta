import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_shortcut_shimmer.dart';

class ScheduleServiceSkeleton extends StatelessWidget {
	const ScheduleServiceSkeleton({super.key});

	@override
	Widget build(BuildContext context) {
		return Skeletonizer(
			enabled: true,
			enableSwitchAnimation: true,
			child: Padding(
				padding: const EdgeInsets.symmetric(horizontal: 16),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						SpacerHeights.h24,
						
						Row(
							children: [
								const ScheduleServiceShortcutShimmer(),

								SpacerWidths.w24,
								
								const ScheduleServiceShortcutShimmer()
							]
						),
						
						SpacerHeights.h24,
						
						Column(
							children: [
								Row(
									children: [
										Expanded(child: Bone(height: 72, borderRadius: BorderRadius.circular(12))),
										const SizedBox(width: 12),
										Expanded(child: Bone(height: 72, borderRadius: BorderRadius.circular(12)))
									]
								),
								
								SpacerHeights.h12,
								
								Row(
									children: [
										Expanded(child: Bone(height: 72, borderRadius: BorderRadius.circular(12))),
										const SizedBox(width: 12),
										Expanded(child: Bone(height: 72, borderRadius: BorderRadius.circular(12)))
									]
								)
							]
						),

						const Spacer(),
						
						Bone(width: double.infinity, height: 48, borderRadius: BorderRadius.circular(24)),
						
						SpacerHeights.h24
					]
				)
			)
		);
	}
}
