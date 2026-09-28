import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/state/app_state.dart';

import 'package:aride/data/models/request/get_address_positions_request.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/usecases/tracking/get_address_positions_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_history_position_usecase.dart';

import 'package:aride/presentation/enums/tracking_history_preset.dart';
import 'package:aride/presentation/models/tracking_history_date_range.dart';
import 'package:aride/presentation/models/tracking_map_data.dart';

import 'package:aride/utils/noop.dart';

class TrackingHistoryViewModel extends FutureViewModel<void> {
	static const TrackingMapData _mapData = TrackingMapData.initial();

	final GetAddressPositionsUseCase _getAddressPositionsUseCase;
	final GetHistoryPositionUseCase _getHistoryPositionUseCase;
	final DateTime Function() _now;
	final TrackingPositionItem vehicle;

	final ReactiveValue<AppState<List<TrackingHistoryDay>>> _historyState =
		ReactiveValue<AppState<List<TrackingHistoryDay>>>(AppState.initial());
	ReactiveValue<AppState<List<TrackingHistoryDay>>> get historyState => _historyState;

	final Map<int, String> _resolvedAddresses = {};
	final Map<int, GetAddressPositionRequest> _pendingAddressRequests = {};
	final Set<int> _loadingAddressIds = {};
	bool _isAddressBatchScheduled = false;

	late TrackingHistoryDateRange _activeRange;
	TrackingHistoryDateRange get activeRange => _activeRange;

	late final DateTime _eventDate;
	TrackingHistoryPreset _activePreset = TrackingHistoryPreset.today;

	DateTime get lastAvailableDate => _dateOnly(_now());

	bool get isEventDateToday => _eventDate == _dateOnly(_now());
	bool get isActiveRangeToday {
		final DateTime today = _dateOnly(_now());

		return _activeRange.start == today && _activeRange.end == today;
	}

	TrackingHistoryPreset get activePreset => _activePreset;
	TrackingMapData get mapData => _mapData;

	TrackingHistoryViewModel({
		required this.vehicle,
		required GetAddressPositionsUseCase getAddressPositionsUseCase,
		required GetHistoryPositionUseCase getHistoryPositionUseCase,
		DateTime Function()? now
	}) : _getAddressPositionsUseCase = getAddressPositionsUseCase,
		_getHistoryPositionUseCase = getHistoryPositionUseCase,
		_now = now ?? DateTime.now {
			final DateTime today = _dateOnly(_now());
			final DateTime parsedEventDate = _dateOnly(DateTime.tryParse(vehicle.eventDate) ?? today);

			_eventDate = parsedEventDate.isAfter(today) ? 
				today : 
				parsedEventDate;
			_activeRange = TrackingHistoryDateRange(
				start: _eventDate,
				end: _eventDate
			);
			_activePreset = isEventDateToday ? 
				TrackingHistoryPreset.today : 
				TrackingHistoryPreset.custom;
		}

	@override
	Future<void> futureToRun() async {
		await runBusyFuture(loadHistory());
	}

	Future<void> loadHistory() async {
		_setHistoryState(AppState.loading());

		final DateFormat formatter = DateFormat(StringConstants.dateTimeFormatIso);
		final Either<Failure, List<TrackingHistoryDay>> result = await runBusyFuture(
			_getHistoryPositionUseCase.run(
				GetHistoryPositionParams(
					trackedUnitType: vehicle.trackerUnitType,
					trackedUnitIntegrationCode: vehicle.trackedUnitIntegrationCode,
					startDatePosition: formatter.format(_startOfDay(_activeRange.start)),
					endDatePosition: formatter.format(_endOfDay(_activeRange.end))
				)
			)
		);

		result.fold(
			(failure) => _setHistoryState(AppState.error(failure)),
			(history) {
				final bool isEmpty = history.every((day) => day.positions.isEmpty);

				_setHistoryState(isEmpty ? AppState.empty() : AppState.success(history));
			}
		);
	}

	String? resolvedAddressFor(int positionId) => _resolvedAddresses[positionId];

	void loadAddressForPosition(HistoryPositionItem position) {
		if (position.address.trim().isNotEmpty ||
			_resolvedAddresses.containsKey(position.id) ||
			_loadingAddressIds.contains(position.id) ||
			_pendingAddressRequests.containsKey(position.id)
		) {
			return;
		}

		_pendingAddressRequests[position.id] = GetAddressPositionRequest(
			idPosition: position.id,
			latitude: position.latitude,
			longitude: position.longitude
		);
		_loadingAddressIds.add(position.id);

		if (_isAddressBatchScheduled) return;

		_isAddressBatchScheduled = true;
		unawaited(Future<void>.microtask(_flushPendingAddressRequests));
	}

	Future<void> _flushPendingAddressRequests() async {
		_isAddressBatchScheduled = false;

		final List<GetAddressPositionRequest> requests = _pendingAddressRequests.values.toList();
		_pendingAddressRequests.clear();

		if (requests.isEmpty) return;

		final Either<Failure, List<PositionAddress>> result = await _getAddressPositionsUseCase.run(requests);

		result.fold(
			(_) { doNothing(); },
			(addresses) {
				for (final PositionAddress item in addresses) {
					final String address = item.address.trim();

					if (address.isNotEmpty) {
						_resolvedAddresses[item.idPosition] = address;
					}
				}
			}
		);

		_loadingAddressIds.removeAll(
			requests.map((request) => request.idPosition).toSet()
		);
		notifyListeners();
	}

	void _setHistoryState(AppState<List<TrackingHistoryDay>> state) {
		_historyState.value = state;
		notifyListeners();
	}

	static DateTime _startOfDay(DateTime date) {
		return DateTime(date.year, date.month, date.day);
	}

	static DateTime _endOfDay(DateTime date) {
		return DateTime(date.year, date.month, date.day, 23, 59, 59);
	}

	Future<void> applyPreset(TrackingHistoryPreset preset) async {
		final DateTime today = _dateOnly(_now());

		late final TrackingHistoryDateRange range;

		switch (preset) {
			case TrackingHistoryPreset.today:
				range = TrackingHistoryDateRange(start: today, end: today);

			case TrackingHistoryPreset.lastThreeDays:
				range = TrackingHistoryDateRange(
					start: today.subtract(const Duration(days: 2)),
					end: today
				);

			case TrackingHistoryPreset.previousWeek:
				final DateTime currentMonday = today.subtract(Duration(days: today.weekday - DateTime.monday)),
					previousSunday = currentMonday.subtract(const Duration(days: 1));

				range = TrackingHistoryDateRange(
					start: previousSunday.subtract(const Duration(days: 6)),
					end: previousSunday
				);

			case TrackingHistoryPreset.previousMonth:
				final DateTime currentMonth = DateTime(today.year, today.month),
					previousMonthStart = DateTime(currentMonth.year, currentMonth.month - 1);

				range = TrackingHistoryDateRange(
					start: previousMonthStart,
					end: currentMonth.subtract(const Duration(days: 1))
				);

			case TrackingHistoryPreset.custom:
				return;
		}

		_activePreset = preset;
		_activeRange = range;

		await loadHistory();
	}

	static DateTime _dateOnly(DateTime date) {
		return DateTime(date.year, date.month, date.day);
	}

	Future<void> applyCustomRange(TrackingHistoryDateRange range) async {
		final DateTime today = _dateOnly(_now()),
			requestedStart = _dateOnly(range.start),
			requestedEnd = _dateOnly(range.end),
			endLimitedToToday = requestedEnd.isAfter(today) ? today : requestedEnd,
			start = requestedStart.isAfter(endLimitedToToday) ? endLimitedToToday : requestedStart,
			maximumEndDate = TrackingHistoryDateRange.maximumEndDate(start),
			end = endLimitedToToday.isAfter(maximumEndDate) ? maximumEndDate : endLimitedToToday;

		_activePreset = TrackingHistoryPreset.custom;
		_activeRange = TrackingHistoryDateRange(start: start, end: end);

		await loadHistory();
	}
}
