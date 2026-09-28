import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class InfoCardWidget extends StatelessWidget {
	final String text;
	final TextAlign textAlign;

	const InfoCardWidget({
		super.key,
		required this.text,
		this.textAlign = TextAlign.center
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.all(12),
			margin: const EdgeInsets.only(left: 8, right: 8, top: 4),
			decoration: BoxDecoration(
				color: AppColors.yellowCard,
				borderRadius: BorderRadius.circular(8),
				border: Border.all(
					color: Theme.of(context).colorScheme.primary,
					width: 0.5
				)
			),
			child: Text(
				text,
				textAlign: textAlign,
				style: TextStyles.bodySmall().copyWith(
					color: AppColors.textDark,
					fontWeight: FontWeight.w300,
					fontSize: 10
				)
			)
		);
	}
}
