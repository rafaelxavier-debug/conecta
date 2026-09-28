import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:aride/data/models/request/get_history_position_request.dart';

import 'package:aride/domain/entities/tracking/tracking_history_day.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/usecases/tracking/get_history_position_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_last_positions_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

@GenerateNiceMocks([MockSpec<TrackingRepository>()])
import 'tracking_usecases_test.mocks.dart';

void main() {
	group('GetHistoryPositionUseCase', () {
		test('returns positions and maps params to request', () async {
			final MockTrackingRepository repository = MockTrackingRepository();
			when(repository.getHistoryPosition(any)).thenAnswer(
				(_) async => [
					const TrackingHistoryDay(date: '2026-06-18', positions: [])
				]
			);
			final GetHistoryPositionUseCase useCase = GetHistoryPositionUseCase(repository);

			final result = await useCase.run(
				const GetHistoryPositionParams(
					trackedUnitType: 1,
					trackedUnitIntegrationCode: 'unit-1',
					startDatePosition: '2026-06-18T20:31:14.297Z',
					endDatePosition: '2026-06-18T20:31:14.298Z'
				)
			);

			expect(result.isRight(), true);
			result.fold(
				(_) => fail('Expected success'),
				(history) => expect(history.first.date, '2026-06-18')
			);
			final GetHistoryPositionRequest request = verify(
				repository.getHistoryPosition(captureAny)
			).captured.single as GetHistoryPositionRequest;
			expect(request.trackedUnitType, 1);
			expect(request.trackedUnitIntegrationCode, 'unit-1');
			expect(request.startDatePosition, '2026-06-18T20:31:14.297Z');
			expect(request.endDatePosition, '2026-06-18T20:31:14.298Z');
		});

		test('returns failure when repository throws', () async {
			final MockTrackingRepository repository = MockTrackingRepository();
			when(repository.getHistoryPosition(any)).thenThrow(
				Exception('history error')
			);
			final GetHistoryPositionUseCase useCase = GetHistoryPositionUseCase(repository);

			final result = await useCase.run(
				const GetHistoryPositionParams(
					trackedUnitType: 1,
					trackedUnitIntegrationCode: 'unit-1',
					startDatePosition: '2026-06-18T20:31:14.297Z',
					endDatePosition: '2026-06-18T20:31:14.298Z'
				)
			);

			expect(result.isLeft(), true);
			result.fold(
				(failure) => expect(failure.message, contains('history error')),
				(_) => fail('Expected failure')
			);
		});
	});

	group('GetLastPositionsUseCase', () {
		test('returns last positions', () async {
			final List<TrackingPositionItem> positions = [
				TrackingPositionItem(positionId: 11)
			];
			final MockTrackingRepository repository = MockTrackingRepository();
			when(repository.getLastPositions()).thenAnswer(
				(_) async => positions
			);
			final GetLastPositionsUseCase useCase = GetLastPositionsUseCase(repository);

			final result = await useCase.run(const NoParams());

			expect(result.isRight(), true);
			result.fold(
				(_) => fail('Expected success'),
				(lastPositions) {
					expect(lastPositions.first.positionId, 11);
				}
			);
			verify(repository.getLastPositions()).called(1);
		});

		test('returns failure when repository throws', () async {
			final MockTrackingRepository repository = MockTrackingRepository();
			when(repository.getLastPositions()).thenThrow(
				Exception('last positions error')
			);
			final GetLastPositionsUseCase useCase = GetLastPositionsUseCase(repository);

			final result = await useCase.run(const NoParams());

			expect(result.isLeft(), true);
			result.fold(
				(failure) => expect(failure.message, contains('last positions error')),
				(_) => fail('Expected failure')
			);
		});
	});
}
