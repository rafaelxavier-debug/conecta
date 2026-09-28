import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/shimmer_view.dart';
import 'package:aride/presentation/fragments/my_contracts/vehicle/my_contracts_vehicle_card.dart';
import 'package:aride/presentation/fragments/my_contracts/no_contracts_section.dart';
import 'package:aride/presentation/fragments/my_contracts/my_contracts_viewmodel.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/models/my_contracts_data.dart';

import 'package:aride/utils/launch_utils.dart';

class MyContractsFragment extends StatefulWidget {
	final void Function(HomeFragment fragment, {required Vehicle vehicle})
	onGoToFragment;

	const MyContractsFragment({super.key, required this.onGoToFragment});

	@override
	State<MyContractsFragment> createState() => _MyContractsFragmentState();
}

class _MyContractsFragmentState extends State<MyContractsFragment> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<MyContractsViewModel>.reactive(
			viewModelBuilder: () => getIt<MyContractsViewModel>(),
			builder: (context, model, child) {
				final AppState<MyContractsData> state = model.myContractsState.value;

				return Scaffold(
					resizeToAvoidBottomInset: true,
					body: SafeArea(
						child: StateHandler<MyContractsData>(
							state: state,
							emptyMessage: l10n.noActiveContract,
							toastBackgroundColor: AppColors.primary,
							toastTextColor: Colors.white,
							loadingWidget: Skeletonizer(
								enabled: true,
								enableSwitchAnimation: true,
								child: SingleChildScrollView(
									physics: const ClampingScrollPhysics(),
									child: Column(children: [_shimmer()])
								)
							),
							contentBuilder: (data) {
								if (data.vehicles.isEmpty) {
									return NoContractSection(
										benefitsList: data.benefits,
										appConfig: appConfig
									);
								}

								return SingleChildScrollView(
									physics: const ClampingScrollPhysics(),
									child: Column(
										children: [
											_vehicles(data.vehicles, isSkeleton: false),

											Divider(),

											_footer()
										]
									)
								);
							}
						)
					)
				);
			}
		);
	}

	Widget _shimmer() {
		return Column(
			children: [
				SpacerHeights.h24,
				ShimmerView(height: 40),
				ShimmerView(height: 200),
				ShimmerView(height: 200)
			]
		);
	}

	Widget _vehicles(List<Vehicle> vehicles, {required bool isSkeleton}) {
		return Padding(
			padding: const EdgeInsets.all(16.0),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					SpacerHeights.h16,

					Text(
						l10n.selectVehicleToViewContracts,
						textAlign: TextAlign.start,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 12,
							color: AppColors.black,
							fontWeight: FontWeight.w500
						)
					),

					SpacerHeights.h32,

					...vehicles.map(
						(vehicle) => Padding(
							padding: const EdgeInsets.only(bottom: 15),
							child: MyContractsVehicleCard(
								onTap: isSkeleton ?
									null :
									() {
										widget.onGoToFragment(
											HomeFragment.myContractsVehicle,
											vehicle: vehicle
										);
									},
								vehicleName: vehicle.name,
								chassis: vehicle.chassiNumber,
								vehicle: vehicle.modelName,
								vehicleType: vehicle.equipmentTypeName,
								color: vehicle.color,
								warranty: vehicle.warranty,
								plate: vehicle.licensePlate,
								appConfig: appConfig,
								imageUrl: vehicle.imgUrl,
								nextService: vehicle.nextReview
							)
						)
					)
				]
			)
		);
	}

	Widget _footer() {
		return Padding(
			padding: const EdgeInsets.all(16.0),
			child: Column(
				children: [
					SpacerHeights.h16,

					Text(
						'${l10n.yourVehicle} "${l10n.contractLabelVehicleName}" ${l10n.noVirtualPlate}',
						textAlign: TextAlign.center,
						style: TextStyles.cardTitle(16)
					),

					SpacerHeights.h16,

					Text(
						l10n.associateVehicleToClub,
						textAlign: TextAlign.center,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 12,
							color: AppColors.black,
							height: 1.5
						)
					),

					SpacerHeights.h16,

					MainAppButton(
						label: l10n.wantVirtualPlate,
						onPressed: () => LaunchUtils.openUrl(appConfig.website),
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.small,
						backgroundColor: appConfig.primaryColor
					),

					SpacerHeights.h15,

					MainAppButton(
						label: l10n.knowAridePark,
						onPressed: () => context.pushAridePark(),
						textColor: appConfig.textOutlineButtonColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.small,
						borderColor: appConfig.primaryColor
					)
				]
			)
		);
	}
}
