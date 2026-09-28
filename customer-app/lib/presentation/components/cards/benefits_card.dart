import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/domain/entities/benefits.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/utils/launch_utils.dart';

import 'package:aride/presentation/components/safe_network_image.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class BenefitsCard extends StatelessWidget {
	final Benefits benefit;
	final AppConfig appConfig;

	const BenefitsCard({
		super.key,
		required this.benefit,
		required this.appConfig
	});

	bool get _isAride => appConfig is ArideConfig;

	EdgeInsets get _cardPadding => _isAride ?
		EdgeInsets.fromLTRB(8.5, 16, 8.5, 8) : 
		EdgeInsets.fromLTRB(22.5, 8, 22.5, 16);

	double get _borderRadius => _isAride ? 16 : 24;
	double get _nameTextSize => _isAride ? 18 : 20;
	double get _discountTextSize => _isAride ? 34 : 36;
	double get _buttonTextSize => _isAride ? 16 : 14;

	@override
	Widget build(BuildContext context) {
		return Card(
			color: Colors.white,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(_borderRadius)
			),
			elevation: 4,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					SafeNetworkImage(
						imageUrl: benefit.pathImage,
						width: double.infinity,
						height: 228,
						fit: BoxFit.cover,
						borderRadius: BorderRadius.vertical(
							top: Radius.circular(16)
						)
					),

					Padding(
						padding: _cardPadding,
						child: Column(
							children: [
								Text(
									benefit.name.toUpperCase(),
									textAlign: TextAlign.center,
									style: TextStyles.h4.copyWith(
										fontSize: _nameTextSize
									)
								),

								SpacerHeights.h4,

								if(benefit.discount.isNotEmpty)
									Text(
										'${benefit.discount.toUpperCase()} ${AppLocalizations.of(context)!.benefitsTextOff}',
										textAlign: TextAlign.center,
										style: TextStyles.discount.copyWith(
											fontSize: _discountTextSize
										)
									),

								SpacerHeights.h4,

								Text(
									benefit.description,
									textAlign: TextAlign.center,
									style: TextStyles.bodySmall(
										color: AppColors.black
									)
								),

								SpacerHeights.h4,

								Divider(
									height: 1,
									color: AppColors.border
								),

								SpacerHeights.h8,

								Text(
									AppLocalizations.of(context)!.benefitsUseCoupon(
										benefit.coupon
									),
									textAlign: TextAlign.center,
									style: TextStyles.subtitle(
										color: AppColors.black
									)
								),

								SpacerHeights.h8,

								MainAppButton(
									label: AppLocalizations.of(context)!.benefitsButtonWantSave,
									onPressed: () {
										LaunchUtils.openUrl(benefit.link);
									},
									textColor: appConfig.onPrimaryColor,
									borderRadius: appConfig.borderRadius,
									type: MainButtonType.none,
									backgroundColor: appConfig.primaryColor,
									fontSize: _buttonTextSize
								)
							]
						)
					)
				]
			)
		);
	}
}
