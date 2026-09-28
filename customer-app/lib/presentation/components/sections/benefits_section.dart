import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/benefits.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/sections/section_title.dart';
import 'package:aride/presentation/components/itens/benefit_item.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class BenefitsSection extends StatelessWidget {
	final List<Benefits>? benefitsList;
	final AppConfig appConfig;

	const BenefitsSection({
		super.key,
		required this.benefitsList,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		final List<Benefits> benefits = benefitsList ?? [];

		if (benefits.isEmpty) {
			return SizedBox.shrink();
		}

		return Column(
			children: [
				ConfigBasedLayout(
					appConfig: appConfig,
					aride: Padding(
						padding: const EdgeInsets.only(left: 16.0),
						child: Align(
							alignment: Alignment.centerLeft,
							child: Text(
								AppLocalizations.of(context)!.benefitsTextToYou,
								style: TextStyles.bodyBold(
									color: AppColors.navBarTitle
								)
							)
						)
					),
					motochefe: SectionTitle(
						title: AppLocalizations.of(context)!.drawerBenefits
					)
				),

				SpacerHeights.h16,

				SingleChildScrollView(
					scrollDirection: Axis.horizontal,
					padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
					child: IntrinsicHeight(
    					child: Row(
							crossAxisAlignment: CrossAxisAlignment.stretch,
							children: [
								for (int i = 0; i < benefits.length; i++) ...[
									BenefitItem(
										benefit: benefits[i],
										appConfig: appConfig
									),

									if (i != benefits.length - 1)
										SpacerWidths.w12
								]
							]
						)
					)
				),

				SpacerHeights.h6
			]
		);
	}
}
