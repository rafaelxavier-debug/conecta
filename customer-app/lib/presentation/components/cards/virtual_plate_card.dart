import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/components/virtual_plate.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class VirtualPlateCard extends StatelessWidget {
	final String vehicleName,
		vehicle,
		vehicleType,
		plate,
		imageUrl,
		countryFlagUrl;
	final AppConfig appConfig;

	const VirtualPlateCard({
		super.key,
		required this.vehicleName,
		required this.vehicle,
		required this.vehicleType,
		required this.plate,
		required this.imageUrl,
		required this.countryFlagUrl,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return Card(
			color: Colors.white,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(16)
			),
			elevation: 3,
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.only(
					left: 16,
					right: 16,
					bottom: 16
				),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Row(
							children: [
								Expanded(
									child: Column(
										mainAxisAlignment: MainAxisAlignment.start,
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												vehicleName,
												style: TextStyles.cardTitle(16)
											),

											SpacerHeights.h8,

											Text(
												vehicleType,
												style: TextStyles.bodyMRegular.copyWith(
													fontWeight: FontWeight.w400,
													fontSize: 16,
													color: AppColors.black
												)
											),

											Text(
												vehicle,
												style: TextStyles.bodyMRegular.copyWith(
													fontWeight: FontWeight.w400,
													fontSize: 16,
													color: AppColors.black
												)
											)
										]
									)
								),

								SpacerWidths.w8,

								Padding(
									padding: const EdgeInsets.all(16.0),
									child: Image.network(
										imageUrl,
										height: 80,
										width: 80,
										fit: BoxFit.contain
									)
								)
							],
						),

						SpacerHeights.h8,

						VirtualPlate(
							plate: plate,
							imageUrl: imageUrl,
							countryFlagUrl: countryFlagUrl,
							appConfig: appConfig
						)
					]
				)
			)
		);
	}
}
