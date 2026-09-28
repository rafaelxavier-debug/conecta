import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/tracking/tracking_bottom_sheet.dart';
import 'package:aride/presentation/pages/tracking/tracking_map.dart';
import 'package:aride/presentation/pages/tracking/tracking_viewmodel.dart';

class TrackingPage extends StatefulWidget {
	const TrackingPage({ super.key });

	@override
	State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
	static const double _mapHeightFactor = 0.52,
		_sheetInitialHeightFactor = 0.5;

	late final AppConfig appConfig;
	late final ValueNotifier<bool> _anchorLoadingNotifier;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
		_anchorLoadingNotifier = ValueNotifier<bool>(false);
	}

	@override
	void dispose() {
		super.dispose();
		_anchorLoadingNotifier.dispose();
	}

	void _handleAnchorState(AppState<bool> anchorState) {
		if (anchorState.isLoading) {
			_anchorLoadingNotifier.value = true;

			return;
		}

		_anchorLoadingNotifier.value = false;

		if (anchorState.isSuccess) {
			Navigator.of(context).pop(true);

			return;
		}

		if (anchorState.isError) {
			context.showSnackBar(
				SnackBarConfig(
					message: AppLocalizations.of(context)!.safeZoneActionError,
				),
			);
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<TrackingViewModel>.reactive(
			viewModelBuilder: () => getIt<TrackingViewModel>(),
			onViewModelReady: (model) {
				model
					..trackPageOpened()
					..anchorState.onChange.listen((state) {
						if (!context.mounted) return;

						_handleAnchorState(state.neu);
					});
			},
			builder: (context, model, child) {
				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.trackingTitle,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop(),
					),
					body: StateHandler<List<TrackingPositionItem>>(
						state: model.trackingState.value,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						emptyMessage: AppLocalizations.of(context)!.trackingEmptyMessage,
						errorAction: Padding(
							padding: const EdgeInsets.symmetric(horizontal: 24),
							child: MainAppButton(
								label: AppLocalizations.of(context)!.trackingRetryButton.toUpperCase(),
								onPressed: model.futureToRun,
								textColor: appConfig.onPrimaryColor,
								borderRadius: appConfig.borderRadius,
								type: MainButtonType.none,
								backgroundColor: appConfig.primaryColor,
								isLoading: false
							)
						),
						contentBuilder: (lastPositionsList) {
							return Stack(
								children: [
									TrackingMap(
										appConfig: appConfig,
										mapData: model.mapData,
										positions: lastPositionsList,
										selectedPositionId: model.selectedPositionId,
										selectedPositionVersion: model.selectedPositionVersion,
										heightFactor: _mapHeightFactor,
										sheetInitialHeightFactor: _sheetInitialHeightFactor,
										callbacks: TrackingMapCallbacks(
											onRefreshPressed: model.refreshTracking,
											onPositionSelected: model.selectPosition
										)
									),

									TrackingBottomSheet(
										primaryColor: appConfig.primaryColor,
										initialHeightFactor: _sheetInitialHeightFactor,
										anchorLoadingListenable: _anchorLoadingNotifier,
										positions: lastPositionsList,
										selectedPositionId: model.selectedPositionId,
										selectedPositionVersion: model.selectedPositionVersion,
										callbacks: TrackingBottomSheetCallbacks(
											onPositionSelected: model.selectPosition,
											onAddressCopied: model.trackAddressCopied,
											onSafeZoneActionClicked: model.trackSafeZoneActionClicked,
											onHistoryActionClicked: (position) {
												model.trackHistoryActionClicked(position);
												context.pushTrackingHistory(position);
											},
											getPositionKey: model.getPositionKey,
											onPositionsChanged: model.removeUnusedPositionKeys,
											shouldScrollSelectedPositionToTop: model.shouldScrollSelectedPositionToTop,
											onEnableAnchor: (vehicle, radius) {
												model.enableAnchor(
													unitTrackerIntegrationCode: vehicle.trackerUnitIntegrationCode,
													tolerance: radius,
													typeUnitTracker: vehicle.trackerUnitType,
													trackerOrder: vehicle.trackerOrder
												);
											},
											onDisableAnchor: (vehicle) {
												model.disableAnchor(
													unitTrackerIntegrationCode: vehicle.trackerUnitIntegrationCode,
													typeUnitTracker: vehicle.trackerUnitType,
													trackerOrder: vehicle.trackerOrder
												);
											}
										)
									)
								]
							);
						}
					)
				);
			}
		);
	}
}
