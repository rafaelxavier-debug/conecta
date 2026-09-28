import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/safe_network_image.dart';
import 'package:aride/presentation/components/vehicle/vehicle_action_dropdown.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

class MyVehiclesVehicleCard extends StatelessWidget {
	final Vehicle vehicle;
	final bool isSelected, isExpanded;
	final VoidCallback onSelect, onToggleExpand, onDelete, onEdit;

	const MyVehiclesVehicleCard({
		super.key,
		required this.vehicle,
		required this.isSelected,
		required this.isExpanded,
		required this.onSelect,
		required this.onToggleExpand,
		required this.onDelete,
		required this.onEdit
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			margin: const EdgeInsets.only(bottom: 12),
			decoration: BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(14),
				border: Border.all(
					color: isSelected ? 
						AppColors.yellow100 : 
						AppColors.inputBorder,
					width: isSelected ? 2 : 1
				),
				boxShadow: const [
					BoxShadow(
						color: AppColors.shadowColor,
						blurRadius: 2,
						offset: Offset(0, 2)
					)
				]
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					_buildHeader(),

					const Padding(
						padding: EdgeInsets.only(top: 12, bottom: 6),
						child: Divider(
							height: 1,
							thickness: 1,
							color: AppColors.inputBorder
						)
					),

					if (isExpanded)
					_buildDetails(AppLocalizations.of(context)!),

					_buildExpandRow()
				]
			)
		);
	}

	Widget _buildHeader() {
		return Padding(
			padding: const EdgeInsets.fromLTRB(12, 12, 4, 0),
			child: Row(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					SafeNetworkImage(
						imageUrl: vehicle.imgUrl,
						width: 60,
						height: 56,
						fit: BoxFit.contain
					),

					SpacerWidths.w12,

					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									vehicle.name,
									style: TextStyles.bodyMEmphasis
								),

								Text(
									vehicle.equipmentTypeName,
									style: TextStyles.bodyMRegular.copyWith(
										color: AppColors.black
									)
								),

								Text(
									vehicle.modelName,
									style: TextStyles.bodyMRegular.copyWith(
										color: AppColors.black
									)
								)
							]
						)
					),

					Row(
						mainAxisSize: MainAxisSize.min,
						crossAxisAlignment: CrossAxisAlignment.center,
						spacing: 12,
						children: [
							GestureDetector(
								onTap: onSelect,
								child: Container(
									width: 22,
									height: 22,
									decoration: BoxDecoration(
										shape: BoxShape.circle,
										border: Border.all(
											color: isSelected ? 
												AppColors.primary : 
												AppColors.border,
											width: 2
										)
									),
									child: isSelected ? Center(
										child: Container(
											width: 10,
											height: 10,
											decoration: BoxDecoration(
												shape: BoxShape.circle,
												color: AppColors.primary
											)
										)
									) : null
								)
							),

							VehicleActionDropdown(
								vehicleSelected: vehicle,
								iconColor: AppColors.black,
								onDeleteVehicle: (_) => onDelete(),
								onEditVehicle: (_) => onEdit()
							)
						]
					)
				]
			)
		);
	}

	Widget _buildDetails(AppLocalizations l10n) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Padding(
					padding: const EdgeInsets.symmetric(
						horizontal: 12,
						vertical: 8
					),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							_detailText('${l10n.chassis}: ${vehicle.chassiNumber}'),

							//TODO - RETIRADO NESSA VERSAO
							//_detailText('${l10n.warranty}: ${vehicle.warranty}')
						]
					)
				)
			]
		);
	}

	Widget _detailText(String text) {
		return Padding(
			padding: const EdgeInsets.only(bottom: 4, left: 22),
			child: Text(
				text, 
				style: TextStyles.bodyMRegular.copyWith(
					color: AppColors.black,
					fontSize: 12
				)
			)
		);
	}

	Widget _buildExpandRow() {
		return Align(
			alignment: Alignment.centerRight,
			child: GestureDetector(
				onTap: onToggleExpand,
				child: Padding(
					padding: const EdgeInsets.fromLTRB(0, 4, 12, 8),
					child: Icon(
						isExpanded ? 
							Icons.arrow_drop_up : 
							Icons.arrow_drop_down,
						size: 24,
						color: AppColors.black
					)
				)
			)
		);
	}
}
