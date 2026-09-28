import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/utils/launch_utils.dart';

class VehicleInformationsCard extends StatelessWidget {
	final Vehicle vehicle;
	final String linkDownloadContract;

	const VehicleInformationsCard({
		super.key,
		required this.vehicle,
		this.linkDownloadContract = '',
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				SpacerHeights.h16,

				Text(
					vehicle.name,
					style: TextStyles.subtitle(color: AppColors.black),
				),

				Padding(
					padding: const EdgeInsets.only(top: 8),
					child: Text(
						vehicle.equipmentTypeName,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 12,
							fontWeight: FontWeight.w500,
							color: AppColors.black,
						),
					),
				),

				_buildInfoRichText(l10n.vehicleModel, vehicle.modelName),

				_buildInfoRichText(l10n.chassis, vehicle.chassiNumber),

				//TODO - RETIRADO NESSA VERSAO
				//_buildInfoRichText(l10n.warranty, vehicle.warranty),

				if (linkDownloadContract.isNotEmpty) ...[
					SpacerHeights.h16,

					GestureDetector(
						onTap: () => LaunchUtils.openUrl(linkDownloadContract),
						child: SizedBox(
							width: 62,
							child: Column(
								spacing: 2,
								crossAxisAlignment: CrossAxisAlignment.center,
								mainAxisAlignment: MainAxisAlignment.start,
								children: [
									SvgPicture.asset('assets/icons/contract_icon.svg'),

									Text(
										l10n.contract,
										textAlign: TextAlign.center,
										style: TextStyles.bodyMRegular.copyWith(
											fontWeight: FontWeight.w300,
											fontSize: 10,
											color: AppColors.black,
										),
									),
								],
							),
						),
					),
				],
			],
		);
	}

	Widget _buildInfoRichText(String label, String value) {
		final TextStyle baseStyle = TextStyles.bodySmall().copyWith(
			fontSize: 12,
			color: AppColors.black,
		);

		return RichText(
			text: TextSpan(
				children: [
					TextSpan(
						text: '$label: ',
						style: baseStyle.copyWith(fontWeight: FontWeight.w700),
					),

					TextSpan(
						text: value.isNotEmpty ? value : '-',
						style: baseStyle.copyWith(fontWeight: FontWeight.w400),
					),
				],
			),
		);
	}
}
