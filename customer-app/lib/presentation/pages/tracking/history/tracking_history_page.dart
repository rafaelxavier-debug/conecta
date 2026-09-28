import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/enums/tracking_history_preset.dart';
import 'package:aride/presentation/models/tracking_history_date_range.dart';
import 'package:aride/presentation/models/tracking_history_sheet_style.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_bottom_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_calendar_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_empty_state.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_error_state.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_filter_sheet.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_map.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_viewmodel.dart';

import 'package:aride/utils/tracking_map_utils.dart';

class TrackingHistoryPage extends StatefulWidget {
	final TrackingPositionItem vehicle;

	const TrackingHistoryPage({super.key, required this.vehicle});

	@override
	State<TrackingHistoryPage> createState() => _TrackingHistoryPageState();
}

class _HistoryContentArgs {
	final AppConfig appConfig;
	final TrackingHistoryViewModel model;
	final List<TrackingHistoryDay> history;
	final Widget? statusContent;

	const _HistoryContentArgs({
		required this.appConfig,
		required this.model,
		required this.history,
		this.statusContent
	});
}

class _TrackingHistoryPageState extends State<TrackingHistoryPage> {
	static const double _sheetInitialHeightFactor = 0.60;

	late final DraggableScrollableController _sheetController;
	HistoryPositionItem? _selectedPosition;

	@override
	void initState() {
		super.initState();
		_sheetController = DraggableScrollableController();
	}

	@override
	void dispose() {
		_sheetController.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		final AppConfig appConfig = GetIt.instance<AppConfig>();

		return ViewModelBuilder<TrackingHistoryViewModel>.reactive(
			viewModelBuilder: () => getIt<TrackingHistoryViewModel>(param1: widget.vehicle),
			builder: (context, model, child) {
				final AppLocalizations l10n = AppLocalizations.of(context)!;

				return Scaffold(
					appBar: MainAppBar(
						title: l10n.trackingHistoryTitle,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<List<TrackingHistoryDay>>(
						state: model.historyState.value,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						emptyMessage: l10n.trackingHistoryEmpty,
						emptyWidget: _buildHistoryContent(
							context,
							_HistoryContentArgs(
								appConfig: appConfig,
								model: model,
								history: const [],
								statusContent: TrackingHistoryEmptyState(
									description: _emptyDescription(l10n, model)
								)
							)
						),
						errorWidget: _buildHistoryContent(
							context,
							_HistoryContentArgs(
								appConfig: appConfig,
								model: model,
								history: const [],
								statusContent: TrackingHistoryErrorState(
									primaryColor: appConfig.primaryColor,
									onRetry: model.loadHistory
								)
							)
						),
						contentBuilder: (history) => _buildHistoryContent(
							context,
							_HistoryContentArgs(appConfig: appConfig, model: model, history: history)
						)
					)
				);
			}
		);
	}

	Widget _buildHistoryContent(BuildContext context, _HistoryContentArgs args) {
		final AppConfig appConfig = args.appConfig;
		final TrackingHistoryViewModel model = args.model;

		return Stack(
			children: [
				Positioned.fill(
					child: TrackingHistoryMap(
						appConfig: appConfig,
						mapData: model.mapData,
						sheetInitialHeightFactor: _sheetInitialHeightFactor,
						history: args.history,
						selectedPosition: _selectedPosition
					)
				),

				TrackingHistoryBottomSheet(
					vehicleName: widget.vehicle.displayName,
					periodLabel: _periodLabel(context, model),
					primaryColor: appConfig.primaryColor,
					initialHeightFactor: _sheetInitialHeightFactor,
					controller: _sheetController,
					history: args.history,
					statusContent: args.statusContent,
					selectedPositionId: _selectedPosition?.id,
					resolvedAddressFor: model.resolvedAddressFor,
					onAddressNeeded: model.loadAddressForPosition,
					onPositionPressed: _toggleSelectedPosition,
					onPeriodPressed: () => _showFilter(context, model, appConfig)
				)
			]
		);
	}

	void _toggleSelectedPosition(HistoryPositionItem position) {
		if (!TrackingMapUtils.hasValidHistoryCoordinates(position)) return;

		setState(() {
			_selectedPosition = _selectedPosition?.id == position.id ? null : position;
		});
	}

	Future<void> _showFilter(
		BuildContext context,
		TrackingHistoryViewModel model,
		AppConfig appConfig
	) async {
		final TrackingHistoryPreset? preset = await showTrackingHistoryFilterSheet(
			context: context,
			activePreset: model.activePreset,
			primaryColor: appConfig.primaryColor,
			borderRadius: appConfig.borderRadius
		);
		if (preset == null || !context.mounted) return;

		if (preset != TrackingHistoryPreset.custom) {
			_clearSelectedPosition();
			await model.applyPreset(preset);

			return;
		}

		final TrackingHistoryDateRange? range = await showTrackingHistoryCalendarSheet(
			context: context,
			activeRange: model.activeRange,
			style: TrackingHistorySheetStyle(
				primaryColor: appConfig.primaryColor,
				borderRadius: appConfig.borderRadius
			),
			lastDate: model.lastAvailableDate
		);
		if (range == null) return;

		_clearSelectedPosition();
		await model.applyCustomRange(range);
	}

	void _clearSelectedPosition() {
		if (_selectedPosition == null) return;

		setState(() => _selectedPosition = null);
	}

	String _periodLabel(BuildContext context, TrackingHistoryViewModel model) {
		if (model.activePreset == TrackingHistoryPreset.today && model.isActiveRangeToday) {
			return AppLocalizations.of(context)!.trackingHistoryToday;
		}

		final DateFormat formatter = DateFormat(StringConstants.dateFormatBr);

		return AppLocalizations.of(context)!.trackingHistoryDateRange(
			formatter.format(model.activeRange.start),
			formatter.format(model.activeRange.end)
		);
	}

	String _emptyDescription(AppLocalizations l10n, TrackingHistoryViewModel model) {
		final DateFormat formatter = DateFormat('dd/MM');

		return l10n.trackingHistoryEmptyDescription(
			formatter.format(model.activeRange.start),
			formatter.format(model.activeRange.end)
		);
	}
}
