import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class StepProgressBar extends StatelessWidget {
	final int totalSteps, completedSteps;

	const StepProgressBar({
		super.key,
		required this.totalSteps,
		required this.completedSteps
	});

	@override
	Widget build(BuildContext context) {
		final List<Widget> children = [];

		for (int i = 0; i < totalSteps; i++) {
			children.add(Expanded(child: _buildSegment(i)));
		}

		return Row(children: children);
	}

	Widget _buildSegment(int index) {
		final bool isFilled = (index + 1) <= completedSteps,
			isFirst = index == 0,
			isLast = index == totalSteps - 1;

		final Radius leftRadius = isFirst ? Radius.circular(8) : Radius.zero,
			rightRadius = isLast ? Radius.circular(8) : Radius.zero;

		return Container(
			height: 6,
			decoration: BoxDecoration(
				color: isFilled ? 
					AppColors.primary : 
					AppColors.border,
				borderRadius: BorderRadius.only(
					topLeft: leftRadius,
					bottomLeft: leftRadius,
					topRight: rightRadius,
					bottomRight: rightRadius
				)
			)
		);
	}
}
