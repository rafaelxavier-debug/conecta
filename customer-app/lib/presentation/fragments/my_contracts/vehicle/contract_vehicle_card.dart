import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/components/oval_container.dart';
import 'package:aride/presentation/components/virtual_plate.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ContractVehicleCard extends StatelessWidget {
	final String contractNumber, termOfContract,
		warranty, virtualPlate;
	final bool status;
	final AppConfig appConfig;
	final VoidCallback? onTap;
	final bool hasVirtualPlate;

	const ContractVehicleCard({
		super.key,
		required this.contractNumber,
		required this.termOfContract,
		required this.virtualPlate,
		required this.status,
		required this.warranty,
		required this.appConfig,
		required this.hasVirtualPlate,
		this.onTap
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Card(
			color: Colors.white,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(16)
			),
			elevation: 3,
			margin: const EdgeInsets.symmetric(
				horizontal: 24,
				vertical: 8
			),
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.all(16),
				child: Column(
					spacing: 8,
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Row(
							children: [
								Expanded(
									child: Text(
										'${l10n.contract}: $contractNumber',
										textAlign: TextAlign.start,
										style: TextStyles.subtitle(
											color: AppColors.black
										)
									)
								),

								Text(
									status ? 
										l10n.enable.toUpperCase() : 
										l10n.disabled.toUpperCase(),
									textAlign: TextAlign.start,
									style: TextStyles.bodyMRegular.copyWith(
										fontSize: 10,
										fontWeight: FontWeight.w300,
										color: AppColors.black
									)
								),

								SpacerWidths.w10,

								OvalContainer(
									width: 16,
									height: 16,
									color: status ? 
										AppColors.alertGreen :
										AppColors.grey150
								)
							]
						),


						Row(
							mainAxisAlignment: MainAxisAlignment.spaceBetween,
							children: [
								Expanded(
									child: Text(
										'${l10n.contractLabelValidity}: $termOfContract',
										style: TextStyles.bodyMRegular.copyWith(
											fontSize: 10,
											fontWeight: FontWeight.w300,
											color: AppColors.textGrey
										)
									)
								)
							]
						),

						SpacerHeights.h4,

						if (hasVirtualPlate)
						VirtualPlate(
							plate: virtualPlate,
							appConfig: appConfig
						),

						GestureDetector(
							onTap: onTap,
							child: Padding(
								padding: const EdgeInsets.only(top: 10.0),
								child: Row(
									spacing: 10,
									crossAxisAlignment: CrossAxisAlignment.center,
									mainAxisAlignment: MainAxisAlignment.end,
									children: [
										Text(
											l10n.contractButtonViewDetails,
											textAlign: TextAlign.start,
											style: TextStyles.bodySmall().copyWith(
												fontSize: 14,
												color: AppColors.black,
												fontWeight: FontWeight.w600
											)
										),

										Icon(
											Icons.arrow_forward_ios,
											color: AppColors.black,
											size: 14
										)
									]
								)
							)
						)
					]
				)
			)
		);
	}
}
