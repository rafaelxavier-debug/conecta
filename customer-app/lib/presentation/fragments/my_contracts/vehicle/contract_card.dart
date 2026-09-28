import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/components/oval_container.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class ContractCard extends StatelessWidget {
	final String contractNumber, statusText,
		itemType, model, validityPeriod;
	final Color statusColor;
	final VoidCallback? onTap;

	const ContractCard({
		super.key,
		required this.contractNumber,
		required this.statusText,
		required this.itemType,
		required this.model,
		required this.validityPeriod,
		required this.statusColor,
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
			child: InkWell(
				onTap: onTap,
				borderRadius: BorderRadius.circular(16),
				child: Container(
					width: double.infinity,
					padding: const EdgeInsets.all(16),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Row(
								mainAxisAlignment: MainAxisAlignment.spaceBetween,
								children: [
									Expanded(
										child: Text(
											contractNumber,
											style: TextStyles.subtitle(
												color: AppColors.black
											).copyWith(
												fontWeight: FontWeight.w700
											)
										)
									),

									Row(
										mainAxisSize: MainAxisSize.min,
										children: [
											Text(
												statusText,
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
												color: statusColor
											)
										]
									)
								]
							),

							SpacerHeights.h8,

							Text(
								itemType,
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 16,
									fontWeight: FontWeight.w400,
									color: AppColors.black
								)
							),

							SpacerHeights.h4,

							Text(
								l10n.homeVehicleModels,
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 16,
									fontWeight: FontWeight.w400,
									color: AppColors.black
								)
							),

							SpacerHeights.h12,

							Row(
								mainAxisAlignment: MainAxisAlignment.spaceBetween,
								children: [
									Expanded(
										child: Text(
											validityPeriod,
											style: TextStyles.bodyMRegular.copyWith(
												fontSize: 10,
												fontWeight: FontWeight.w300,
												color: AppColors.black
											)
										)
									),

									Icon(
										Icons.arrow_drop_up,
										color: AppColors.black,
										size: 24
									)
								]
							)
						]
					)
				)
			)
		);
	}
}
