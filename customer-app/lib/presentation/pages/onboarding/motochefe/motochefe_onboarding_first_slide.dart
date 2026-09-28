import 'package:aride/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/app/theme/text_styles.dart';

class MotochefeOnboardingFirstSlide extends StatelessWidget {
	final String type, image, logoPath, title, description;

	const MotochefeOnboardingFirstSlide({
		super.key,
		required this.type,
		required this.image,
		required this.logoPath,
		required this.title,
		required this.description
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			child: Column(
				children: [
					SpacerHeights.h72,

					Padding(
						padding: const EdgeInsets.symmetric(
							horizontal: 24,
							vertical: 24
						),
						child: Image.asset(
							logoPath,
							fit: BoxFit.cover,
							alignment: Alignment.center
						)
					),

					SpacerHeights.h48,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
							title,
							style: TextStyles.h4.copyWith(
								fontSize: 20,
								color: AppColors.white
							),
							textAlign: TextAlign.center
						)
					),

					SpacerHeights.h24,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
							description,
							style: TextStyles.bodyMRegular,
							textAlign: TextAlign.center
						)
					),

					SpacerHeights.h42,

					Image.asset(
						image,
						width: double.infinity,
						height: 101
					)
				]
			)
		);
	}
}
