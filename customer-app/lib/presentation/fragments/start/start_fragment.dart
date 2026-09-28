import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/fragments/start/start_aride_content.dart';
import 'package:aride/presentation/fragments/start/start_motochefe_content.dart';
import 'package:aride/presentation/fragments/start/start_viewmodel.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/models/start_data.dart';

import 'package:aride/utils/noop.dart';

class StartFragment extends StatefulWidget {
	final VoidCallback nearbyStoreCallback;
	final bool hasSession;
	final VoidCallback? onContracts, onTracking, onSchedule, onEclub;

	const StartFragment({
		super.key,
		required this.nearbyStoreCallback,
		required this.hasSession,
		this.onContracts,
		this.onTracking,
		this.onSchedule,
		this.onEclub
	});

	@override
	State<StartFragment> createState() => _StartFragmentState();
}

class _StartFragmentState extends State<StartFragment> {
	late final AppConfig appConfig;

	bool get _isAride => appConfig is ArideConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<StartViewModel>.reactive(
			viewModelBuilder: () => getIt<StartViewModel>(param1: _isAride),
			onViewModelReady: (model) {
				model.deleteState.onChange.listen((state) {
					if (!context.mounted) return;

					context.handleAction(
						state: state.neu,
						appConfig: appConfig,
						onSuccess: () {
							doNothing();
						}
					);
				});
			},
			builder: (context, model, child) {
				final AppState<StartData> state = model.pageState.value;

				return StateHandler<StartData>(
					state: state,
					toastBackgroundColor: appConfig.primaryColor,
					toastTextColor: appConfig.onPrimaryColor,
					contentBuilder: (data) {
						return ConfigBasedLayout(
							appConfig: appConfig,
							aride: StartArideContent(
								appConfig: appConfig,
								data: data
							),
							motochefe: StartMotochefeContent(
								appConfig: appConfig,
								data: data,
								hasSession: widget.hasSession,
								nearbyStoreCallback: widget.nearbyStoreCallback,
								onDeleteVehicle: model.deleteVehicle,
								onContracts: widget.onContracts,
								onTracking: widget.onTracking,
								onSchedule: widget.onSchedule,
								onEclub: widget.onEclub
							)
						);
					}
				);
			}
		);
	}
}
