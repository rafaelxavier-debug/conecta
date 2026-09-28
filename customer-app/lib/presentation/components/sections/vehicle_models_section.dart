import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/itens/equipment_item.dart';
import 'package:aride/presentation/components/sections/section_title.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

class VehicleModelsSection extends StatelessWidget {
	final List<EquipmentModel>? equipmentList;
	final VoidCallback nearbyStoreCallback;

	const VehicleModelsSection({
		super.key,
		this.equipmentList,
		required this.nearbyStoreCallback
	});

	@override
	Widget build(BuildContext context) {
		final List<EquipmentModel> equipments = equipmentList ?? [];

		if (equipments.isEmpty) {
			return SizedBox.shrink();
		}

		return Column(
			children: [
				SectionTitle(
					title: AppLocalizations.of(context)!.homeVehicleModels,
					onTap: () => context.pushEquipmentModels(
						nearbyStoreCallback: doNothing,
					),
				),

				SpacerHeights.h16,

				SingleChildScrollView(
					scrollDirection: Axis.horizontal,
					padding: const EdgeInsets.symmetric(horizontal: 24),
					child: Row(
						children: [
							for (int i = 0; i < equipments.length; i++) ...[
								EquipmentItem(
									title: equipments[i].name,
									titleFontSize: 12,
									imageUrl: equipments[i].mainPhotoLink,
									imageWitdh: 103,
									imageHeight: 83,
									onTap: () => context.pushEquipmentDetail(
										equipment:  equipments[i],
										nearbyStoreCallback: nearbyStoreCallback
									)
								),

								if (i != equipments.length - 1) SpacerWidths.w10
							]
						]
					)
				),

				SpacerHeights.h6
			]
		);
	}
}
