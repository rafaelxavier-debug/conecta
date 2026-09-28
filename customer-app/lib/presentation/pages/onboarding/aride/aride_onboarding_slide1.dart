import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/app/theme/text_styles.dart';

class ArideOnboardingSlide1 extends StatelessWidget {
	final String image, title, description;
	final AppConfig appConfig;

	const ArideOnboardingSlide1({
		super.key,
		required this.image,
		required this.title,
		required this.description,
		required this.appConfig,
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			child: Column(
				children: [
					SpacerHeights.h120,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
							title,
							style: TextStyles.bodyMRegular.copyWith(
								fontSize: 34,
								fontWeight: FontWeight.w600,
								color: appConfig.primaryColorDark
							),
							textAlign: TextAlign.center
						)
					),

					SpacerHeights.h48,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
							description,
							style: TextStyles.bodyMRegular.copyWith(
								fontSize: 18,
								color: AppColors.black,
								fontWeight: FontWeight.w500,
							),
							textAlign: TextAlign.center
						)
					),

					SpacerHeights.h48,

					Image.asset(
						image,
						width: double.infinity,
						height: 171
					)
				]
			)
		);
	}
}
