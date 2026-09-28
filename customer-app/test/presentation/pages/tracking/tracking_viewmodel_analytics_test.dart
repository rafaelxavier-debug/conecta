import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'package:aride/app/service/analytics_service.dart';

import 'package:aride/data/models/request/get_history_position_request.dart';
import 'package:aride/data/models/request/get_address_positions_request.dart';

import 'package:aride/domain/constants/analytics_constants.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/position_address.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/rule/disable_anchor_usecase.dart';
import 'package:aride/domain/usecases/rule/enable_anchor_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_last_positions_usecase.dart';

import 'package:aride/presentation/pages/tracking/tracking_viewmodel.dart';

class _RecordedEvent {
	final String name;
	final Map<String, Object> parameters;

	const _RecordedEvent(this.name, this.parameters);
}

class _RecordingAnalyticsService implements AnalyticsService {
	final List<_RecordedEvent> events = [];

	@override
	Future<void> logEvent({
		required String name,
		Map<String, Object>? parameters,
	}) async {
		events.add(_RecordedEvent(name, parameters ?? {}));
	}
}

class _TrackingRepository implements TrackingRepository {
	@override
	Future<List<PositionAddress>> getAddressPositions(
		List<GetAddressPositionRequest> requests,
	) async => [];

	@override
	Future<List<TrackingHistoryDay>> getHistoryPosition(
		GetHistoryPositionRequest request,
	) async {
		return [];
	}

	@override
	Future<List<TrackingPositionItem>> getLastPositions() async {
		return [];
	}
}

class _MockEnableAnchorUseCase extends Mock implements EnableAnchorUseCase {}

class _MockDisableAnchorUseCase extends Mock implements DisableAnchorUseCase {}

void main() {
	test('tracks tracking events with the expected parameters', () async {
		final _RecordingAnalyticsService analyticsService = _RecordingAnalyticsService();
		final TrackingViewModel viewModel = TrackingViewModel(
			analyticsService: analyticsService,
			getLastPositionsUseCase: GetLastPositionsUseCase(_TrackingRepository()),
			enableAnchorUseCase: _MockEnableAnchorUseCase(),
			disableAnchorUseCase: _MockDisableAnchorUseCase()
		);
		final TrackingPositionItem position = TrackingPositionItem(
			positionId: 1,
			trackedUnitIntegrationCode: 'vehicle-42'
		);

		viewModel
			..trackPageOpened()
			..selectPosition(position)
			..trackAddressCopied(position)
			..trackSafeZoneActionClicked(position)
			..trackHistoryActionClicked(position)
			..selectPosition(position);

		await viewModel.refreshTracking();

		expect(analyticsService.events.map((event) => event.name), [
			AnalyticsConstants.trackingPageOpened,
			AnalyticsConstants.vehicleSelected,
			AnalyticsConstants.addressCopied,
			AnalyticsConstants.safeZoneActionClicked,
			AnalyticsConstants.historyActionClicked,
			AnalyticsConstants.positionsUpdated
		]);

		for (final _RecordedEvent event in analyticsService.events) {
			expect(
				event.parameters[AnalyticsConstants.timestampParameter],
				isA<int>()
			);
		}
		for (final _RecordedEvent event in analyticsService.events.sublist(1, 5)) {
			expect(
				event.parameters[AnalyticsConstants.vehicleIdParameter],
				'vehicle-42'
			);
		}

		expect(
			analyticsService.events.first.parameters,
			isNot(contains(AnalyticsConstants.vehicleIdParameter))
		);
		expect(
			analyticsService.events.last.parameters,
			isNot(contains(AnalyticsConstants.vehicleIdParameter))
		);
	});
}
