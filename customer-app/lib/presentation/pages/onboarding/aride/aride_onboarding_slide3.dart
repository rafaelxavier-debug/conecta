import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

class ArideOnboardingSlide3 extends StatelessWidget {
	final String image, title, description, boldDescription;
	final VoidCallback onTap;
	final AppConfig appConfig;

	const ArideOnboardingSlide3({
		super.key,
		required this.image,
		required this.title,
		required this.onTap,
		required this.description,
		required this.boldDescription,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				Image.asset(
					image,
					width: double.infinity,
					fit: BoxFit.cover,
					alignment: Alignment.center
				),

				Expanded(
					child: SingleChildScrollView(
						padding: const EdgeInsets.only(bottom: 16),
						child: Column(
							children: [
								SpacerHeights.h31,

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: Text(
										title,
										style: TextStyles.h2.copyWith(
											fontSize: 24,
											fontWeight: FontWeight.w600,
											color: AppColors.primaryDark,
											height: 1.4
										),
										textAlign: TextAlign.center
									)
								),

								SpacerHeights.h22,

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: RichText(
										textAlign: TextAlign.center,
										text: TextSpan(
											style: TextStyles.bodyMRegular.copyWith(
												fontSize: 16,
												color: AppColors.black,
												fontWeight: FontWeight.w400
											),
											children: [
												TextSpan(
													text: description
												),

												TextSpan(
													text: boldDescription,
													style: TextStyles.bodyMEmphasis.copyWith(
														fontSize: 16,
														color: AppColors.black,
														fontWeight: FontWeight.bold
													)
												)
											]
										)
									)
								),

								Padding(
									padding: const EdgeInsets.all(24),
									child: MainAppButton(
										label: AppLocalizations.of(context)!.introMainButtonSlide3,
										onPressed: onTap,
										textColor: AppColors.textButton,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.none,
										backgroundColor: AppColors.primary
									)
								)
							]
						)
					)
				)
			]
		);
	}
}
