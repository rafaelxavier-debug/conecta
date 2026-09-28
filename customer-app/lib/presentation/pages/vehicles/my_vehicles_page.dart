import 'dart:async';

import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/dialogs/vehicle_delete_dialog.dart';
import 'package:aride/presentation/pages/vehicles/my_vehicles_viewmodel.dart';
import 'package:aride/presentation/pages/vehicles/widgets/my_vehicles_vehicle_card.dart';

class MyVehiclesPage extends StatefulWidget {
	final List<Vehicle> vehicles;
	final Vehicle? selectedVehicle;

	const MyVehiclesPage({
		super.key,
		required this.vehicles,
		this.selectedVehicle
	});

	@override
	State<MyVehiclesPage> createState() => _MyVehiclesPageState();
}

class _MyVehiclesPageState extends State<MyVehiclesPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	Future<void> _showDeleteDialog(
		BuildContext ctx,
		Vehicle vehicle,
		MyVehiclesViewModel model
	) async {
		await showDialog<void>(
			context: ctx,
			barrierDismissible: false,
			builder: (dialogCtx) => VehicleDeleteDialog(
				vehicleName: vehicle.name,
				onDelete: () {
					Navigator.of(dialogCtx).pop();

					unawaited(model.deleteVehicle(vehicle.vehicleId));
				},
				onCancel: () => Navigator.of(dialogCtx).pop()
			)
		);
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<MyVehiclesViewModel>.reactive(
			viewModelBuilder: () => MyVehiclesViewModel(),
			onViewModelReady: (model) {
				model
					..setData(widget.vehicles, widget.selectedVehicle)
					..deleteState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () => doNothing()
						);
					});
			},
			builder: (context, model, _) => Scaffold(
				appBar: MainAppBar(
					title: AppLocalizations.of(context)!.myVehiclesTitle,
					showBackButton: true,
					showNotifications: false,
					onBack: () => Navigator.of(context).pop()
				),
				body: SafeArea(
					child: Column(
						children: [
							Expanded(
								child: _buildList(context, model)
							)
						]
					)
				)
			)
		);
	}

	Widget _buildList(BuildContext context, MyVehiclesViewModel model) {
		return SingleChildScrollView(
			padding: const EdgeInsets.all(16),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text(
						AppLocalizations.of(context)!.myVehiclesSubtitle,
						style: TextStyles.bodySmall(color: AppColors.black)
					),

					SpacerHeights.h16,

					...model.vehicles.map(
						(vehicle) => MyVehiclesVehicleCard(
							vehicle: vehicle,
							isSelected: model.selectedVehicle?.vehicleId == vehicle.vehicleId,
							isExpanded: model.expandedVehicleId == vehicle.vehicleId,
							onSelect: () => model.selectVehicle(vehicle),
							onToggleExpand: () => model.toggleExpand(vehicle.vehicleId),
							onDelete: () => _showDeleteDialog(context, vehicle, model),
							onEdit: () => context.pushEditVehicle(vehicle),
						)
					),

					_buildFooter(context, model)
				]
			)
		);
	}

	Widget _buildFooter(BuildContext context, MyVehiclesViewModel model) {
		return Padding(
			padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
			child: Column(
				mainAxisSize: MainAxisSize.min,
				children: [
					MainAppButton(
						label: AppLocalizations.of(context)!.myVehiclesChangeButton,
						onPressed: () => Navigator.of(context).pop(model.selectedVehicle),
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.large,
						backgroundColor: appConfig.primaryColor
					),
					
					SpacerHeights.h12,

					GestureDetector(
						onTap: () => context.pushRegisterVehicle(),
						child: Text(
							AppLocalizations.of(context)!.myVehiclesAddVehicleButton,
							style: TextStyles.title(color: AppColors.black)
						)
					)
				]
			)
		);
	}
}
