import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceProgressDivider extends StatelessWidget {
	final int step, totalSteps;

	const ScheduleServiceProgressDivider({
		super.key,
		required this.step,
		required this.totalSteps
	});

	@override
	Widget build(BuildContext context) {
		return ClipRRect(
			borderRadius: BorderRadius.circular(24),
			child: Row(
				children: List.generate(totalSteps, (index) {
					return Expanded(
						child: Container(
							height: 6,
							color: index < step
								? AppColors.primary
								: AppColors.lightGrayFill
						)
					);
				})
			)
		);
	}
}
