import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/vehicle/vehicle_action_dropdown.dart';
import 'package:aride/presentation/pages/vehicles/vehicle_header_viewmodel.dart';
import 'package:aride/presentation/components/dialogs/vehicle_delete_dialog.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class VehicleHeader extends StatelessWidget {
	final bool hasSession;
	final List<Vehicle> vehicles;
	final Function(Vehicle)? onDelete, onVehicleSelected;

	const VehicleHeader({
		super.key,
		required this.hasSession,
		required this.vehicles,
		this.onDelete,
		this.onVehicleSelected
	});

	@override
	Widget build(BuildContext context) {
		final AppConfig appConfig = GetIt.instance<AppConfig>();

		return ViewModelBuilder<VehicleHeaderViewModel>.reactive(
			key: ObjectKey(vehicles),
			viewModelBuilder: () => VehicleHeaderViewModel(),
			onViewModelReady: (model) => model.syncSelection(vehicles),
			builder: (context, model, _) {
				if (vehicles.isEmpty) {
					return _buildEmpty(context, appConfig);
				}

				return _buildContent(context, model);
			},
		);
	}

	Widget _buildEmpty(BuildContext context, AppConfig appConfig) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Container(
			width: double.infinity,
			padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
			decoration: const BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.only(
					bottomLeft: Radius.circular(16),
					bottomRight: Radius.circular(16)
				),
				boxShadow: [
					BoxShadow(
						color: AppColors.shadowColor,
						blurRadius: 2,
						offset: Offset(0, 1)
					)
				]
			),
			child: Column(
				mainAxisSize: MainAxisSize.min,
				children: [
					Text(
						l10n.homeVehicleHeaderNoVehicle,
						style: TextStyles.bodyMMedium.copyWith(
							color: AppColors.black
						),
						textAlign: TextAlign.center
					),

					SpacerHeights.h12,

					MainAppButton(
						label: l10n.homeVehicleHeaderButton,
						onPressed: () {
							if (hasSession) {
								context.pushRegisterVehicle();

								return;
							}

							context.pushLogin();
						},
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.none,
						backgroundColor: appConfig.primaryColor
					)
				]
			)
		);
	}

	Widget _buildContent(BuildContext context, VehicleHeaderViewModel model) {
		final Vehicle vehicle = model.selectedVehicle ?? vehicles.first;

		return GestureDetector(
			behavior: HitTestBehavior.opaque,
			onTap: () => _handleCardTap(context, model),
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
				decoration: const BoxDecoration(
					color: AppColors.white,
					borderRadius: BorderRadius.only(
						bottomLeft: Radius.circular(16),
						bottomRight: Radius.circular(16)
					),
					boxShadow: [
						BoxShadow(
							color: AppColors.shadowColor,
							blurRadius: 2,
							offset: Offset(0, 1)
						)
					]
				),
				child: Row(
					crossAxisAlignment: CrossAxisAlignment.center,
					children: [
						Container(
							width: 40,
							height: 40,
							decoration: BoxDecoration(
								color: AppColors.vehicleIconBackground,
								borderRadius: BorderRadius.circular(12)
							),
							alignment: Alignment.center,
							child: SvgPicture.asset(
								'assets/icons/vehicle.svg',
								width: 24,
								height: 22,
								colorFilter: const ColorFilter.mode(
									AppColors.black,
									BlendMode.srcIn
								)
							)
						),

						SpacerWidths.w12,

						Expanded(child: _buildVehicleInfo(vehicle)),

						if (onDelete != null)
						VehicleActionDropdown(
							vehicleSelected: vehicle,
							iconColor: AppColors.black,
							onDeleteVehicle: (v) => _showDeleteDialog(context, v),
							onEditVehicle: (v) => context.pushEditVehicle(v)
						)
					]
				)
			)
		);
	}

	Widget _buildVehicleInfo(Vehicle vehicle) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			mainAxisAlignment: MainAxisAlignment.center,
			children: [
				Text(
					vehicle.name,
					style: TextStyles.bodyMEmphasis.copyWith(
						color: AppColors.black,
						fontSize: 18
					),
					maxLines: 1,
					overflow: TextOverflow.ellipsis
				),

				Text(
					vehicle.modelName,
					style: TextStyles.bodySmall(color: AppColors.black).copyWith(
						fontSize: 14,
						fontWeight: FontWeight.w400
					),
					maxLines: 1,
					overflow: TextOverflow.ellipsis
				)
			]
		);
	}

	Future<void> _handleCardTap(
		BuildContext context,
		VehicleHeaderViewModel model,
	) async {
		final Vehicle? result = await context.pushMyVehicles(
			vehicles: vehicles,
			selectedVehicle: model.selectedVehicle
		);

		if (result != null) {
			model.selectVehicle(result);
			onVehicleSelected?.call(result);
		}
	}

	Future<void> _showDeleteDialog(BuildContext context, Vehicle vehicle) async {
		await showDialog<void>(
			context: context,
			barrierDismissible: false,
			builder: (dialogCtx) => VehicleDeleteDialog(
				vehicleName: vehicle.name,
				onDelete: () {
					Navigator.of(dialogCtx).pop();
					onDelete?.call(vehicle);
				},
				onCancel: () => Navigator.of(dialogCtx).pop()
			)
		);
	}
}
