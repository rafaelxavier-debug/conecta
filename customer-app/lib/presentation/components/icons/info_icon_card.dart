import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class InfoIconCard extends StatelessWidget {
	final String text;
	final Widget icon;
	final Color borderColor;
	final double iconSize, borderWidth, width;
	final VoidCallback? onTap;

	const InfoIconCard({
		super.key,
		required this.text,
		required this.icon,
		this.borderColor = AppColors.infoBorder,
		this.iconSize = 40,
		this.borderWidth = 2,
		this.width = 120,
		this.onTap
	});

	@override
	Widget build(BuildContext context) {
		final double containerSize = iconSize + borderWidth * 2 + 8;

		return InkWell(
			onTap: onTap,
			borderRadius: BorderRadius.circular(12),
			child: Container(
				width: width,
				padding: const EdgeInsets.only(top: 10),
				decoration: BoxDecoration(
					color: Colors.white,
					border: Border.all(color: Colors.transparent),
					borderRadius: BorderRadius.circular(12),
				),
				child: Column(
					mainAxisSize: MainAxisSize.min,
					crossAxisAlignment: CrossAxisAlignment.center,
					mainAxisAlignment: MainAxisAlignment.start,
					children: [
						Container(
							width: containerSize,
							height: containerSize,
							padding: EdgeInsets.all(14),
							decoration: BoxDecoration(
								shape: BoxShape.circle,
								border: Border.all(
									color: borderColor,
									width: borderWidth
								)
							),
							alignment: Alignment.center,
							child: SizedBox(
								width: iconSize,
								height: iconSize,
								child: icon
							)
						),

						SpacerHeights.h12,

						Text(
							text,
							textAlign: TextAlign.center,
							style: const TextStyle(
								fontSize: 12,
								fontWeight: FontWeight.w600,
								color: Colors.black
							)
						)
					]
				)
			)
		);
	}
}
