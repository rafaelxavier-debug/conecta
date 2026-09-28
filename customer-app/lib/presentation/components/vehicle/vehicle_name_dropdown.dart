import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

class VehicleNameDropdown extends StatelessWidget {
	final List<Vehicle> vehicles;
	final Vehicle? vehicleSelected;
	final Function(Vehicle?) onChangeVehicle;
	final VoidCallback onAddVehicle;

	const VehicleNameDropdown({
		super.key,
		required this.vehicles,
		required this.vehicleSelected,
		required this.onChangeVehicle,
		required this.onAddVehicle
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			padding: const EdgeInsets.symmetric(
				horizontal: 12
			),
			child: DropdownButtonHideUnderline(
				child: DropdownButton2<Vehicle?>(
					value: vehicleSelected,
					dropdownStyleData: DropdownStyleData(
						decoration: BoxDecoration(
							color: AppColors.header,
							borderRadius: BorderRadius.circular(8)
						),
						padding: EdgeInsets.zero
					),
					iconStyleData: const IconStyleData(
						icon: Icon(
							Icons.arrow_drop_down,
							color: AppColors.white
						)
					),
					menuItemStyleData: const MenuItemStyleData(
						padding: EdgeInsets.zero
					),
					style: TextStyles.bodyLarge(),
					onChanged: (item) {
						if (item == null) {
							onAddVehicle();
						} else {
							onChangeVehicle(item);
						}
					},
					items: [
						...vehicles.map((vehicle) {
							return DropdownMenuItem<Vehicle?>(
								value: vehicle,
								child: Container(
									padding: EdgeInsets.symmetric(
										horizontal: 8
									),
									child: Text(
										vehicle.name,
										style: TextStyles.bodyMMedium
									)
								)
							);
						}),

						DropdownMenuItem<Vehicle?>(
							value: null,
							child: SizedBox(
								height: double.infinity,
								child: Container(
									decoration: BoxDecoration(
										color: AppColors.yellow200
									),
									padding: EdgeInsets.symmetric(
										horizontal: 8
									),
									child: Row(
										crossAxisAlignment: CrossAxisAlignment.center,
										children: [
											const Icon(
												Icons.add_circle_outline,
												color: AppColors.black,
												size: 20
											),

											SpacerWidths.w6,

											Text(
												AppLocalizations.of(context)!.homeVehicleHeaderDropDownButton,
												style: TextStyles.button,
												textHeightBehavior: const TextHeightBehavior(
													applyHeightToFirstAscent: false,
													applyHeightToLastDescent: false
												)
											)
										]
									)
								)
							)
						)
					]
				)
			)
		);
	}
}
