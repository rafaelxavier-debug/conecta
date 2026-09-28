import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/benefits.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/sections/benefits_section.dart';

class NoContractSection extends StatelessWidget {
	final List<Benefits>? benefitsList;
	final AppConfig appConfig;

	const NoContractSection({
		super.key,
		required this.benefitsList,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Column(
			spacing: 16,
			children: [
				SpacerHeights.h16,

				Padding(
					padding: const EdgeInsets.all(16.0),
					child: Text(
						l10n.noActiveContract,
						textAlign: TextAlign.center,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 12,
							height: 1.4,
							fontWeight: FontWeight.w500,
							color: AppColors.black
						)
					)
				),

				BenefitsSection(
					benefitsList: benefitsList,
					appConfig: appConfig
				)
			]
		);
	}
}
