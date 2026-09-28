import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceDayCell extends StatelessWidget {
	final DateTime date;
	final bool isToday;
	final bool isInMonth;
	final bool isSelected;
	final bool isPast;
	final Color primaryColor;
	final VoidCallback? onTap;

	const ScheduleServiceDayCell({
		super.key,
		required this.date,
		required this.isToday,
		required this.isInMonth,
		required this.isSelected,
		required this.isPast,
		required this.primaryColor,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		final Color textColor = isPast || !isInMonth ? 
			AppColors.textGrey : 
			AppColors.black;

		return GestureDetector(
			onTap: onTap,
			child: Center(
				child: AnimatedContainer(
					duration: const Duration(milliseconds: 120),
					width: 32,
					height: 32,
					margin: const EdgeInsets.all(2),
					decoration: BoxDecoration(
						color: isSelected ? primaryColor : AppColors.transparent,
						shape: BoxShape.circle,
						border: isToday && !isSelected ? 
							Border.all(color: primaryColor, width: 1.5) : 
							null
					),
					child: Center(
						child: Text(
							'${date.day}',
							style: TextStyles.meta(
								color: isSelected ? AppColors.black : textColor
							).copyWith(
								fontWeight: isSelected || isToday ? FontWeight.w700 : FontWeight.w500
							)
						)
					)
				)
			)
		);
	}
}
