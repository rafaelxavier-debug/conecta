import 'package:external_app_launcher/external_app_launcher.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/presentation/models/home_definition.dart';
import 'package:aride/presentation/fragments/start/start_fragment.dart';
import 'package:aride/presentation/fragments/support/support_fragment.dart';
import 'package:aride/presentation/fragments/benefits/benefits_fragment.dart';
import 'package:aride/presentation/fragments/stores/stores_fragment.dart';
import 'package:aride/presentation/fragments/my_contracts/my_contracts_fragment.dart';
import 'package:aride/presentation/fragments/my_contracts/vehicle/my_contract_vehicle_fragment.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_fragment.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_others_fragment.dart';
import 'package:aride/presentation/fragments/assistance/assistance_fragment.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';

class HomeDefinitionBuilder {
	static HomeDefinition build({required AppConfig appConfig}) {
		if (appConfig is ArideConfig) {
			return HomeDefinition(
				initialFragment: HomeFragment.start,
				titles: {
					HomeFragment.support: (l10n) => l10n.homeSupport,
					HomeFragment.benefits: (l10n) => l10n.drawerBenefits
				},
				builders: {
					HomeFragment.start: (_, viewModel) => StartFragment(
						nearbyStoreCallback: () => viewModel.setFragment(HomeFragment.stores),
						hasSession: viewModel.sessionUser != null,
					),
					HomeFragment.assistance: (_, __) => const AssistanceFragment(),
					HomeFragment.benefits: (_, __) => const BenefitsFragment(),
					HomeFragment.support: (_, __) => const SupportFragment()
				},
				showFloatingBottomAppBar: true
			);
		}

		return HomeDefinition(
			initialFragment: HomeFragment.start,
			titles: {
				HomeFragment.stores: (l10n) => l10n.homeStores,
				HomeFragment.support: (l10n) => l10n.homeSupport,
				HomeFragment.benefits: (l10n) => l10n.drawerBenefits,
				HomeFragment.myContracts: (l10n) => l10n.drawerMyContracts,
				HomeFragment.scheduleService: (l10n) => l10n.drawerScheduleService,
				HomeFragment.scheduleServiceOthers: (l10n) => l10n.scheduleServiceTitle
			},
			builders: {
				HomeFragment.start: (context, viewModel) => StartFragment(
					nearbyStoreCallback: () => viewModel.setFragment(HomeFragment.stores),
					hasSession: viewModel.sessionUser != null,
					onContracts: viewModel.navigateToMyContracts,
					onTracking: _openTrackingApp,
					onSchedule: () => viewModel.setFragment(HomeFragment.scheduleService),
					onEclub: () => context.pushEClubWebView()
				),
				HomeFragment.stores: (_, __) => const StoresFragment(),
				HomeFragment.support: (_, __) => const SupportFragment(),
				HomeFragment.benefits: (_, __) => const BenefitsFragment(),
				HomeFragment.myContracts: (_, viewModel) => MyContractsFragment(
					onGoToFragment: (frag, {required vehicle}) {
						viewModel
							..setSelectedVehicle(vehicle)
							..setFragment(frag);
					}
				),
				HomeFragment.scheduleService: (_, viewModel) => ScheduleServiceFragment(
					onGoToOthers: () => viewModel.setFragment(HomeFragment.scheduleServiceOthers)
				),
				HomeFragment.scheduleServiceOthers: (_, __) => const ScheduleServiceOthersFragment(),
				HomeFragment.myContractsVehicle: (_, viewModel) => MyContractVehicleFragment(
					key: ValueKey(viewModel.selectedVehicle?.vehicleId),
					vehicle: viewModel.selectedVehicle ?? Vehicle(),
					onVehicleChanged: (v) => viewModel.changeContractsVehicle(v)
				)
			},
			showFloatingBottomAppBar: false
		);
	}

	static Future<void> _openTrackingApp() async {
		await LaunchApp.openApp(
			androidPackageName: 'br.com.systemsat.ssxmobile',
			iosUrlScheme: 'ssxmobile://',
			appStoreLink: 'itms-apps://itunes.apple.com/br/app/ssx-mobile/id1556904614',
			openStore: true
		);
	}
}
