import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class RegisterUserHeader extends StatelessWidget {
	final String imagePath, description;

	const RegisterUserHeader({
		super.key,
		required this.imagePath,
		required this.description
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				Image.asset(
					imagePath,
					height: 99
				),

				Text(
					description,
					style: TextStyles.bodyMRegular,
					textAlign: TextAlign.center
				),

				SpacerHeights.h16
			]
		);
	}
}
