import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ServiceItem extends StatelessWidget {
	final String label;
	final VoidCallback onTap;
	final IconData? icon;
	final Widget? iconWidget;
	final double? width;

	const ServiceItem({
		super.key,
		required this.label,
		required this.onTap,
		this.icon,
		this.iconWidget,
		this.width
	}) : assert(
		icon != null || iconWidget != null,
		'Provide either icon or iconWidget'
	);

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: SizedBox(
				width: width,
				child: Column(
					mainAxisSize: MainAxisSize.min,
					children: [
						Container(
							width: 56,
							height: 56,
							decoration: BoxDecoration(
								shape: BoxShape.circle,
								border: Border.all(
									color: AppColors.primary,
									width: 2
								)
							),
							child: Center(
								child: iconWidget ?? Icon(
									icon,
									size: 24,
									color: AppColors.black
								)
							)
						),

						SpacerHeights.h8,

						Text(
							label,
							textAlign: TextAlign.center,
							style: TextStyles.serviceItemTitle
						)
					]
				)
			)
		);
	}
}
