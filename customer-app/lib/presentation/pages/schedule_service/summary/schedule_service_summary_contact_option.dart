import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSummaryContactOption extends StatelessWidget {
	final Widget icon;
	final Color iconBg;
	final String title, subtitle;
	final bool checked;
	final VoidCallback onTap;

	const ScheduleServiceSummaryContactOption({
		super.key,
		required this.icon,
		required this.iconBg,
		required this.title,
		required this.subtitle,
		required this.checked,
		required this.onTap
	});

	Widget _checkmark() {
		if (checked) {
			return Container(
				width: 22,
				height: 22,
				decoration: const BoxDecoration(
					color: AppColors.yellow100,
					shape: BoxShape.circle
				),
				child: const Icon(
					Icons.check,
					size: 14,
					color: AppColors.black
				)
			);
		}

		return Container(
			width: 22,
			height: 22,
			decoration: BoxDecoration(
				border: Border.all(color: AppColors.border, width: 1.5),
				shape: BoxShape.circle
			)
		);
	}

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: AnimatedContainer(
				duration: const Duration(milliseconds: 120),
				padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
				decoration: BoxDecoration(
					color: checked ? AppColors.yellowTint : AppColors.white,
					borderRadius: BorderRadius.circular(14),
					border: Border.all(
						color: checked ? AppColors.yellow100 : AppColors.inputBorder,
						width: checked ? 2 : 1
					)
				),
				child: Row(
					children: [
						Container(
							width: 40,
							height: 40,
							decoration: BoxDecoration(
								color: checked ? AppColors.yellow100 : AppColors.lightGrayFill,
								borderRadius: BorderRadius.circular(12)
							),
							child: icon
						),

						SpacerWidths.w12,

						Expanded(
							child: Column(
								crossAxisAlignment: CrossAxisAlignment.start,
								children: [
									Text(
										title,
										style: TextStyles.meta(
											color: AppColors.black
										).copyWith(fontWeight: FontWeight.w700)
									),

									Text(
										subtitle,
										maxLines: 1,
										overflow: TextOverflow.ellipsis,
										style: TextStyles.meta()
									)
								]
							)
						),

						_checkmark()
					]
				)
			)
		);
	}
}
