import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/virtual_plate.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/launch_utils.dart';

class VehicleInformationSection extends StatelessWidget {
	final Vehicle vehicle;
	final AppConfig appConfig;

	const VehicleInformationSection({
		super.key,
		required this.vehicle,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return SizedBox(
			width: double.infinity,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					if (vehicle.licensePlate.isNotEmpty)
					Padding(
						padding: const EdgeInsets.only(
							left: 12,
							right: 12,
							bottom: 18,
							top: 18
						),
						child: VirtualPlate(
							plate: vehicle.licensePlate,
							appConfig: appConfig
						)
					),
						
					Padding(
						padding: const EdgeInsets.only(
							left: 16,
							right: 16,
							top: 16
						),
						child: Text(
							vehicle.name,
							style: TextStyles.subtitle(
								color: AppColors.black
							)
						)
					),

					_buildInfoRichText(
						l10n.chassis,
						vehicle.chassiNumber
					),

					_buildInfoRichText(
						l10n.color,
						vehicle.color
					),

					_buildInfoRichText(
						l10n.warranty,
						vehicle.warranty
					),

					_buildInfoRichText(
						l10n.nextService,
						vehicle.nextReview
					),

					if (vehicle.nameUserManual.isNotEmpty)
					Padding(
						padding: const EdgeInsets.only(bottom: 6.0),
						child: Align(
							alignment: Alignment.centerLeft,
							child: GestureDetector(
								onTap: () => LaunchUtils.openUrl(
									vehicle.nameUserManual
								),
								child: SizedBox(
									width: 62,
									child: Column(
										spacing: 2,
										crossAxisAlignment: CrossAxisAlignment.center,
										mainAxisAlignment: MainAxisAlignment.start,
										children: [
											SvgPicture.asset(
												'assets/icons/manual_icon.svg'
											),

											Text(
												AppLocalizations.of(context,)!.equipmentModelsVehicleManual,
												textAlign: TextAlign.center,
												style: TextStyles.bodyMRegular.copyWith(
													fontWeight: FontWeight.w300,
													fontSize: 10,
													color: AppColors.black
												)
											)
										]
									)
								)
							)
						)
					),

					Padding(
						padding: const EdgeInsets.only(top: 10.0),
						child: Divider()
					)
				]
			)
		);
	}

	Widget _buildInfoRichText(String title, String value) {
		final String safeValue = value.trim().isEmpty ? '-' : value;

		return Padding(
			padding: const EdgeInsets.only(
				left: 16,
				right: 16
			),
			child: RichText(
				text: TextSpan(
					style: TextStyles.bodySmall().copyWith(
						fontSize: 12,
						color: AppColors.black
					),
					children: [
						TextSpan(
							text: '$title - ',
							style: TextStyles.bodySmall().copyWith(
								fontSize: 12,
								fontWeight: FontWeight.w600,
								color: AppColors.black
							)
						),

						TextSpan(
							text: safeValue,
							style: TextStyles.bodySmall().copyWith(
								fontSize: 12,
								fontWeight: FontWeight.w400,
								color: AppColors.black
							)
						)
					]
				)
			)
		);
	}
}
