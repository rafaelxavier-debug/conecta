import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceSlotChip extends StatelessWidget {
	final AvailableSlot slot;
	final bool isSelected;
	final bool isPast;
	final Color primaryColor;
	final VoidCallback? onTap;

	const ScheduleServiceSlotChip({
		super.key,
		required this.slot,
		required this.isSelected,
		required this.isPast,
		required this.primaryColor,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		final bool disabled = isPast || !slot.available;

		return GestureDetector(
			onTap: onTap,
			child: AnimatedContainer(
				duration: const Duration(milliseconds: 120),
				alignment: Alignment.center,
				padding: const EdgeInsets.symmetric(
					horizontal: 18,
					vertical: 10
				),
				decoration: BoxDecoration(
					color: isSelected ? 
						primaryColor : 
						disabled ? 
							AppColors.lightGrayFill : 
							AppColors.white,
					borderRadius: BorderRadius.circular(24),
					border: Border.all(
						color: isSelected ? 
							primaryColor : 
							disabled ? 
								AppColors.transparent : 
								AppColors.inputBorder,
						width: 1.5
					),
					boxShadow: isSelected || disabled ? 
						null : 
						MarketplaceStyles.cardShadow
				),
				child: Text(
					slot.time,
					style: TextStyles.meta(
						color: disabled ? 
						AppColors.textGrey :
						AppColors.black
					).copyWith(
						fontWeight: isSelected ? 
							FontWeight.w700 : 
							FontWeight.w600,
						fontSize: 13,
						decoration: disabled && !isPast ? 
							TextDecoration.lineThrough : 
							null
					)
				)
			)
		);
	}
}
