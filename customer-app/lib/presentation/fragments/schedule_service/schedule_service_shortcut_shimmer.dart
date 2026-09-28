import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class ScheduleServiceShortcutShimmer extends StatelessWidget {
	const ScheduleServiceShortcutShimmer({super.key});

	@override
	Widget build(BuildContext context) {
		return Column(
			mainAxisSize: MainAxisSize.min,
			children: [
				Bone.circle(size: 56),
				
				SpacerHeights.h8,

				Bone(width: 56, height: 12, borderRadius: BorderRadius.circular(6))
			]
		);
	}
}
