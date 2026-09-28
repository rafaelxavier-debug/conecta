import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ScheduleServiceStoreSkeleton extends StatelessWidget {
	const ScheduleServiceStoreSkeleton({super.key});

	@override
	Widget build(BuildContext context) {
		return Skeletonizer(
			enabled: true,
			enableSwitchAnimation: true,
			child: ListView.builder(
				padding: const EdgeInsets.only(top: 8, bottom: 16),
				itemCount: 5,
				itemBuilder: (_, __) => const _StoreCardBone()
			)
		);
	}
}

class _StoreCardBone extends StatelessWidget {
	const _StoreCardBone();

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
			child: Bone(
				width: double.infinity,
				height: 120,
				borderRadius: BorderRadius.circular(16)
			)
		);
	}
}
