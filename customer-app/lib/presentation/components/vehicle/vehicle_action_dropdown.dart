import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/models/config/action_menu_config.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

class VehicleActionDropdown extends StatelessWidget {
	final Vehicle vehicleSelected;
	final Function(Vehicle) onDeleteVehicle, onEditVehicle;
	final Color iconColor;

	const VehicleActionDropdown({
		super.key,
		required this.vehicleSelected,
		required this.onDeleteVehicle,
		required this.onEditVehicle,
		this.iconColor = AppColors.white
	});

	@override
	Widget build(BuildContext context) {
		return DropdownButton2<String>(
			customButton: Padding(
				padding: const EdgeInsets.symmetric(horizontal: 4),
				child: Icon(Icons.more_vert, color: iconColor, size: 22)
			),
			underline: const SizedBox.shrink(),
			value: null,
			dropdownStyleData: DropdownStyleData(
				width: 155,
				padding: EdgeInsets.zero,
				decoration: BoxDecoration(
					color: AppColors.header,
					borderRadius: BorderRadius.circular(8)
				)
			),
			menuItemStyleData: const MenuItemStyleData(
				height: 48,
				padding: EdgeInsets.zero
			),
			onChanged: (value) {
				if (value == StringConstants.menuDeleteVehicle) {
					onDeleteVehicle(vehicleSelected);

					return;
				}

				if (value == StringConstants.menuEditVehicle) {
					onEditVehicle(vehicleSelected);

					return;
				}
			},
			items: [
				DropdownMenuItem<String>(
					value: StringConstants.menuDeleteVehicle,
					child: _buildItem(
						ActionMenuItemConfig(
							icon: Icons.delete_outline,
							text: AppLocalizations.of(context)!.homeVehicleHeaderDeleteButton,
							background: AppColors.yellow200,
							textColor: AppColors.black
						)
					)
				),

				DropdownMenuItem<String>(
					value: StringConstants.menuEditVehicle,
					child: _buildItem(
						ActionMenuItemConfig(
							icon: Icons.edit_outlined,
							text: AppLocalizations.of(context)!.homeVehicleHeaderEditButton,
							textColor: AppColors.white
						)
					)
				)
			]
		);
	}

	Widget _buildItem(ActionMenuItemConfig config) {
		return SizedBox(
			height: double.infinity,
			child: Container(
				padding: const EdgeInsets.only(right: 8),
				decoration: BoxDecoration(color: config.background),
				child: Row(
					mainAxisAlignment: MainAxisAlignment.center,
					crossAxisAlignment: CrossAxisAlignment.center,
					children: [
						Icon(config.icon, size: 20, color: config.textColor),

						SpacerWidths.w6,

						Text(
							config.text,
							style: TextStyles.button.copyWith(color: config.textColor),
							textHeightBehavior: const TextHeightBehavior(
								applyHeightToFirstAscent: false,
								applyHeightToLastDescent: false
							)
						)
					]
				)
			)
		);
	}
}
