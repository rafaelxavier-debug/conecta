import 'package:flutter/material.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/app/theme/text_styles.dart';

class VehicleInformations extends StatelessWidget {
	final Vehicle vehicle;
	final AppLocalizations l10n;

	const VehicleInformations({
		super.key,
		required this.vehicle,
		required this.l10n
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				SpacerHeights.h16,

				Text(
					vehicle.name,
					style: TextStyles.subtitle(
						color: AppColors.black
					),
				),

				SpacerHeights.h8,

				_buildInfoText(
					vehicle.equipmentTypeName
				),

				_buildInfoText(
					'${l10n.registerVehicleInputModel}: ${vehicle.modelName}'
				),

				_buildInfoText(
					'${l10n.chassis}: ${vehicle.chassiNumber}'
				),

				_buildInfoText(
					'${l10n.color}: vehicle.color'
				),

				_buildInfoText(
					'${l10n.warranty}: ${vehicle.warranty}'
				),

				SpacerHeights.h16
			]
		);
	}

	Widget _buildInfoText(String text) {
		return Text(
			text,
			style: TextStyles.bodySmall().copyWith(
				fontSize: 12,
				fontWeight: FontWeight.w500,
				color: AppColors.black
			)
		);
	}
}
