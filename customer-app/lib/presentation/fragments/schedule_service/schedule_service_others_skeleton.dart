import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
class ScheduleServiceOthersSkeleton extends StatelessWidget {
	const ScheduleServiceOthersSkeleton({super.key});

	@override
	Widget build(BuildContext context) {
		return Skeletonizer(
			child: Padding(
				padding: const EdgeInsets.symmetric(horizontal: 16),
				child: Column(
					children: List.generate(6, (_) => Padding(
						padding: const EdgeInsets.only(bottom: 12),
						child: Bone(
							width: double.infinity,
							height: 56,
							borderRadius: BorderRadius.circular(12)
						)
					))
				)
			)
		);
	}
}
