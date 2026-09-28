import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ContractStatusBadge extends StatelessWidget {
	final bool isActive;
	final String label;

	const ContractStatusBadge({
		super.key,
		required this.isActive,
		required this.label
	});

	@override
	Widget build(BuildContext context) {
		return Row(
			mainAxisSize: MainAxisSize.min,
			children: [
				Text(
					label,
					style: TextStyles.bodySmall(
						color: AppColors.darkBorder,
					).copyWith(
						fontWeight: FontWeight.w600,
						fontSize: 12
					)
				),

				SpacerWidths.w8,

				Container(
					width: 12,
					height: 12,
					decoration: BoxDecoration(
						color: isActive ? 
							AppColors.alertGreen : 
							AppColors.border,
						shape: BoxShape.circle
					)
				)
			]
		);
	}
}
