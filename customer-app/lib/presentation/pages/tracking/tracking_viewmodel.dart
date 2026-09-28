import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:stacked/stacked.dart';
import 'package:dartz/dartz.dart';

import 'package:aride/app/service/analytics_service.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/constants/analytics_constants.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/usecases/rule/disable_anchor_usecase.dart';
import 'package:aride/domain/usecases/rule/enable_anchor_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_last_positions_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

import 'package:aride/presentation/models/tracking_map_data.dart';

class TrackingViewModel extends FutureViewModel<void> {
	static const TrackingMapData _initialMapData = TrackingMapData.initial();

	int? _selectedPositionId;
	int _selectedPositionVersion = 0;
	final Map<int, GlobalKey> _positionKeys = <int, GlobalKey>{};

	final AnalyticsService _analyticsService;
	final GetLastPositionsUseCase _getLastPositionsUseCase;
	final EnableAnchorUseCase _enableAnchorUseCase;
	final DisableAnchorUseCase _disableAnchorUseCase;

	final ReactiveValue<AppState<List<TrackingPositionItem>>> _trackingState =
		ReactiveValue<AppState<List<TrackingPositionItem>>>(AppState.initial());
	ReactiveValue<AppState<List<TrackingPositionItem>>> get trackingState => _trackingState;

	final ReactiveValue<AppState<bool>> _anchorState =
		ReactiveValue<AppState<bool>>(AppState.initial());
	ReactiveValue<AppState<bool>> get anchorState => _anchorState;

	int? get selectedPositionId => _selectedPositionId;
	int get selectedPositionVersion => _selectedPositionVersion;

	TrackingMapData get mapData => _initialMapData;

	TrackingViewModel({
		required AnalyticsService analyticsService,
		required GetLastPositionsUseCase getLastPositionsUseCase,
		required EnableAnchorUseCase enableAnchorUseCase,
		required DisableAnchorUseCase disableAnchorUseCase,
	}) : _analyticsService = analyticsService,
		_getLastPositionsUseCase = getLastPositionsUseCase,
		_enableAnchorUseCase = enableAnchorUseCase,
		_disableAnchorUseCase = disableAnchorUseCase;

	@override
	Future<void> futureToRun() async {
		await _getLastPositions();
	}

	Future<Either<Failure, List<TrackingPositionItem>>> _getLastPositions() async {
		_setTrackingState(AppState.loading());

		final Either<Failure, List<TrackingPositionItem>> result = await runBusyFuture(
			_getLastPositionsUseCase.run(const NoParams())
		);

		result.fold(
			(failure) => _setTrackingState(AppState.error(failure)),
			(response) => _setTrackingState(AppState.success(response))
		);

		return result;
	}

	void _setTrackingState(AppState<List<TrackingPositionItem>> newState) {
		_trackingState.value = newState;
		notifyListeners();
	}

	Future<void> enableAnchor({
		required String unitTrackerIntegrationCode,
		required int tolerance,
		required int typeUnitTracker,
		required int trackerOrder
	}) async {
		_setAnchorState(AppState.loading());

		final Either<Failure, bool> result = await runBusyFuture(
			_enableAnchorUseCase.run(
				EnableAnchorParams(
					unitTrackerIntegrationCode: unitTrackerIntegrationCode,
					tolerance: tolerance,
					typeUnitTracker: typeUnitTracker,
					trackerOrder: trackerOrder
				)
			)
		);

		result.fold(
			(failure) => _setAnchorState(AppState.error(failure)),
			(enabled) => _setAnchorState(AppState.success(enabled))
		);
	}

	void _setAnchorState(AppState<bool> newState) {
		_anchorState.value = newState;
		notifyListeners();
	}

	Future<void> disableAnchor({
		required String unitTrackerIntegrationCode,
		required int typeUnitTracker,
		required int trackerOrder,
	}) async {
		_setAnchorState(AppState.loading());

		final Either<Failure, bool> result = await runBusyFuture(
			_disableAnchorUseCase.run(
				DisableAnchorParams(
					unitTrackerIntegrationCode: unitTrackerIntegrationCode,
					typeUnitTracker: typeUnitTracker,
					trackerOrder: trackerOrder
				)
			)
		);
		
		result.fold(
			(failure) => _setAnchorState(AppState.error(failure)),
			(disabled) => _setAnchorState(AppState.success(disabled))
		);
	}

	GlobalKey getPositionKey(int positionId) {
		return _positionKeys.putIfAbsent(positionId, GlobalKey.new);
	}

	bool shouldScrollSelectedPositionToTop() {
		return _selectedPositionId != null;
	}

	void selectPosition(TrackingPositionItem position) {
		final bool isSelectingPosition = _selectedPositionId != position.positionId;

		_selectedPositionId = isSelectingPosition ? position.positionId : null;
		_selectedPositionVersion++;

		if (isSelectingPosition) {
			_trackAnalyticsEvent(
				AnalyticsConstants.vehicleSelected,
				position: position
			);
		}

		notifyListeners();
	}

	void removeUnusedPositionKeys(List<TrackingPositionItem> positions) {
		final Set<int> positionIds = positions
			.map((position) => position.positionId)
			.toSet();

		_positionKeys.removeWhere((positionId, _) {
			return !positionIds.contains(positionId);
		});
	}

	Future<void> refreshTracking() async {
		_trackAnalyticsEvent(AnalyticsConstants.positionsUpdated);
		clearSelectedPosition();

		await _getLastPositions();
	}

	void trackPageOpened() {
		_trackAnalyticsEvent(AnalyticsConstants.trackingPageOpened);
	}

	void trackAddressCopied(TrackingPositionItem position) {
		_trackAnalyticsEvent(AnalyticsConstants.addressCopied, position: position);
	}

	void trackSafeZoneActionClicked(TrackingPositionItem position) {
		_trackAnalyticsEvent(
			AnalyticsConstants.safeZoneActionClicked,
			position: position
		);
	}

	void trackHistoryActionClicked(TrackingPositionItem position) {
		_trackAnalyticsEvent(
			AnalyticsConstants.historyActionClicked,
			position: position
		);
	}

	void _trackAnalyticsEvent(
		String eventName, {
		TrackingPositionItem? position
	}) {
		unawaited(
			_analyticsService.logEvent(
				name: eventName,
				parameters: {
					AnalyticsConstants.timestampParameter: DateTime.now().millisecondsSinceEpoch,
					if (position != null)
						AnalyticsConstants.vehicleIdParameter: position.trackedUnitIntegrationCode
				}
			)
		);
	}

	void clearSelectedPosition() {
		_selectedPositionId = null;
		_selectedPositionVersion++;
		notifyListeners();
	}
}
