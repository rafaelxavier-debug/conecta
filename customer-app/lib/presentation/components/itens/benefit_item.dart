import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/benefits.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/launch_utils.dart';

class BenefitItem extends StatelessWidget {
	final Benefits benefit;
	final AppConfig appConfig;

	const BenefitItem({
		super.key,
		required this.benefit,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return SizedBox(
			width: 188,
			child: Card(
				color: Colors.white,
				shape: RoundedRectangleBorder(
					borderRadius: BorderRadius.circular(16)
				),
				elevation: 4,
				child: Padding(
					padding: EdgeInsets.all(8),
					child: Column(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						children: [
							ConstrainedBox(
								constraints: const BoxConstraints(minHeight: 70),
								child: Align(
									alignment: Alignment.center,
									child: Column(
										mainAxisSize: MainAxisSize.min,
										children: [
											Text(
												benefit.name.toUpperCase(),
												textAlign: TextAlign.center,
												style: TextStyles.h4.copyWith(
													fontSize: 16,
													height: 1.0
												),
												maxLines: 2,
												overflow: TextOverflow.ellipsis
											),

											SpacerHeights.h4,

											if (benefit.discount.isNotEmpty)
											Text(
												'${benefit.discount.toUpperCase()} ${AppLocalizations.of(context)!.benefitsTextOff}',
												textAlign: TextAlign.center,
												style: TextStyles.discount.copyWith(fontSize: 20)
											)
										]
									)
								)
							),

							Divider(height: 1, color: AppColors.border),

							ConstrainedBox(
								constraints: const BoxConstraints(minHeight: 35),
								child: Align(
									alignment: Alignment.center,
									child: Text(
										AppLocalizations.of(context)!.benefitsUseCoupon(
											benefit.coupon,
										),
										textAlign: TextAlign.center,
										style: TextStyles.subtitle(
											color: AppColors.black
										)
									)
								)
							),

							MainAppButton(
								label: AppLocalizations.of(context)!.benefitsButtonWantSave,
								onPressed: () {
									LaunchUtils.openUrl(benefit.link);
								},
								textColor: appConfig.onPrimaryColor,
								borderRadius: appConfig.borderRadius,
								type: MainButtonType.smaller,
								backgroundColor: appConfig.primaryColor,
								width: 137,
								fontSize: 12
							)
						]
					)
				)
			)
		);
	}
}
