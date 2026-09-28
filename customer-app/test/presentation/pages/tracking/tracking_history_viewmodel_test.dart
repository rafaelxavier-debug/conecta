import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:aride/data/models/request/get_address_positions_request.dart';
import 'package:aride/data/models/request/get_history_position_request.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/tracking/get_address_positions_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_history_position_usecase.dart';
import 'package:aride/presentation/enums/tracking_history_preset.dart';
import 'package:aride/presentation/models/tracking_history_date_range.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_viewmodel.dart';

class _TrackingRepository implements TrackingRepository {
	GetHistoryPositionRequest? lastRequest;
	List<GetAddressPositionRequest>? lastAddressRequests;
	int historyCallCount = 0;
	int addressCallCount = 0;
	Completer<List<PositionAddress>>? addressCompleter;
	List<TrackingHistoryDay> result = const [
		TrackingHistoryDay(
			date: '2026-08-20',
			positions: [HistoryPositionItem(id: 1)]
		)
	];

	@override
	Future<List<TrackingHistoryDay>> getHistoryPosition(GetHistoryPositionRequest request) async {
		lastRequest = request;
		historyCallCount++;

		return result;
	}

	@override
	Future<List<TrackingPositionItem>> getLastPositions() async => [];

	@override
	Future<List<PositionAddress>> getAddressPositions(List<GetAddressPositionRequest> requests) async {
		lastAddressRequests = requests;
		addressCallCount++;

		return addressCompleter?.future ?? [];
	}
}

void main() {
	late _TrackingRepository repository;
	late TrackingHistoryViewModel viewModel;

	setUp(() {
		repository = _TrackingRepository();
		viewModel = TrackingHistoryViewModel(
			vehicle: TrackingPositionItem(
				trackerUnitType: 3,
				trackedUnitIntegrationCode: 'unit-42',
				eventDate: '2026-08-17T16:54:03Z',
			),
			getAddressPositionsUseCase: GetAddressPositionsUseCase(repository),
			getHistoryPositionUseCase: GetHistoryPositionUseCase(repository),
			now: () => DateTime(2026, 8, 20, 22, 30)
		);
	});

	test('loads event day using full-day request contract', () async {
		await viewModel.loadHistory();

		expect(repository.lastRequest?.trackedUnitType, 3);
		expect(repository.lastRequest?.trackedUnitIntegrationCode, 'unit-42');
		expect(viewModel.lastAvailableDate, DateTime(2026, 8, 20));
		expect(viewModel.isEventDateToday, false);
		expect(viewModel.activePreset, TrackingHistoryPreset.custom);
		expect(repository.lastRequest?.startDatePosition, '2026-08-17T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-08-17T23:59:59');
		expect(viewModel.historyState.value.isSuccess, true);
		expect(repository.historyCallCount, 1);
	});

	test('applies calendar presets', () async {
		await viewModel.applyPreset(TrackingHistoryPreset.today);
		expect(repository.lastRequest?.startDatePosition, '2026-08-20T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-08-20T23:59:59');
		expect(viewModel.isActiveRangeToday, true);

		await viewModel.applyPreset(TrackingHistoryPreset.lastThreeDays);
		expect(repository.lastRequest?.startDatePosition, '2026-08-18T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-08-20T23:59:59');

		await viewModel.applyPreset(TrackingHistoryPreset.previousWeek);
		expect(repository.lastRequest?.startDatePosition, '2026-08-10T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-08-16T23:59:59');

		await viewModel.applyPreset(TrackingHistoryPreset.previousMonth);
		expect(repository.lastRequest?.startDatePosition, '2026-07-01T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-07-31T23:59:59');
		expect(repository.historyCallCount, 4);
	});

	test(
		'allows dates after event date and clamps future dates to today',
		() async {
			repository.result = [];

			final Future<void> applyFuture = viewModel.applyCustomRange(
				TrackingHistoryDateRange(
					start: DateTime(2026, 8, 5),
					end: DateTime(2026, 8, 25)
				)
			);

			expect(viewModel.historyState.value.isLoading, true);
			expect(repository.lastRequest?.startDatePosition, '2026-08-05T00:00:00');
			expect(repository.lastRequest?.endDatePosition, '2026-08-20T23:59:59');

			await applyFuture;

			expect(viewModel.activePreset, TrackingHistoryPreset.custom);
			expect(viewModel.historyState.value.isEmpty, true);
		},
	);

	test('clamps a future event date to today', () async {
		final TrackingHistoryViewModel futureEventViewModel = TrackingHistoryViewModel(
			vehicle: TrackingPositionItem(
				trackerUnitType: 3,
				trackedUnitIntegrationCode: 'unit-42',
				eventDate: '2026-08-25T16:54:03Z',
			),
			getAddressPositionsUseCase: GetAddressPositionsUseCase(repository),
			getHistoryPositionUseCase: GetHistoryPositionUseCase(repository),
			now: () => DateTime(2026, 8, 20, 22, 30)
		);

		await futureEventViewModel.loadHistory();

		expect(futureEventViewModel.activeRange.start, DateTime(2026, 8, 20));
		expect(repository.lastRequest?.startDatePosition, '2026-08-20T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-08-20T23:59:59');
	});

	test('limits custom range to one calendar month', () async {
		await viewModel.applyCustomRange(
			TrackingHistoryDateRange(
				start: DateTime(2026, 6, 30),
				end: DateTime(2026, 8, 20)
			)
		);

		expect(repository.lastRequest?.startDatePosition, '2026-06-30T00:00:00');
		expect(repository.lastRequest?.endDatePosition, '2026-07-30T23:59:59');
	});

	test('adjusts one-month limit to the last day of shorter months', () {
		expect(
			TrackingHistoryDateRange.maximumEndDate(DateTime(2026, 1, 31)),
			DateTime(2026, 2, 28)
		);
		expect(
			TrackingHistoryDateRange.maximumEndDate(DateTime(2028, 1, 31)),
			DateTime(2028, 2, 29)
		);
	});

	test('batches and caches addresses requested by visible positions', () async {
		repository.addressCompleter = Completer<List<PositionAddress>>();

		const HistoryPositionItem first = HistoryPositionItem(
			id: 10,
			latitude: -22.9,
			longitude: -43.2
		);
		const HistoryPositionItem second = HistoryPositionItem(
			id: 11,
			latitude: -22.8,
			longitude: -43.1
		);

		viewModel
			..loadAddressForPosition(first)
			..loadAddressForPosition(second)
			..loadAddressForPosition(first);
		await Future<void>.delayed(Duration.zero);

		expect(repository.addressCallCount, 1);
		expect(repository.lastAddressRequests?.map((item) => item.idPosition), [
			10,
			11
		]);
		expect(viewModel.resolvedAddressFor(10), isNull);

		repository.addressCompleter!.complete(const [
			PositionAddress(idPosition: 10, address: 'Rua A'),
			PositionAddress(idPosition: 11, address: 'Rua B'),
		]);
		await Future<void>.delayed(Duration.zero);

		expect(viewModel.resolvedAddressFor(10), 'Rua A');
		expect(viewModel.resolvedAddressFor(11), 'Rua B');

		viewModel.loadAddressForPosition(first);
		await Future<void>.delayed(Duration.zero);

		expect(repository.addressCallCount, 1);
	});
}
