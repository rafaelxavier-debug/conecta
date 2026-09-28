import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:aride/data/models/request/disable_anchor_request.dart';
import 'package:aride/data/models/request/enable_anchor_request.dart';

import 'package:aride/domain/repositories/rule_repository.dart';
import 'package:aride/domain/usecases/rule/disable_anchor_usecase.dart';
import 'package:aride/domain/usecases/rule/enable_anchor_usecase.dart';

@GenerateNiceMocks([MockSpec<RuleRepository>()])
import 'rule_usecases_test.mocks.dart';

void main() {
	group('EnableAnchorUseCase', () {
		test('returns enabled result and maps params to request', () async {
			final MockRuleRepository repository = MockRuleRepository();
			when(repository.enableAnchor(any)).thenAnswer((_) async => true);
			final EnableAnchorUseCase useCase = EnableAnchorUseCase(repository);

			final result = await useCase.run(
				const EnableAnchorParams(
					unitTrackerIntegrationCode: 'unit-1',
					tolerance: 100,
					typeUnitTracker: 1,
					trackerOrder: 2
				)
			);

			expect(result.isRight(), true);
			result.fold(
				(_) => fail('Expected success'),
				(enabled) => expect(enabled, true)
			);
			final EnableAnchorRequest request = verify(
				repository.enableAnchor(captureAny)
			).captured.single as EnableAnchorRequest;
			expect(request.unitTrackerIntegrationCode, 'unit-1');
			expect(request.tolerance, 100);
			expect(request.typeUnitTracker, 1);
			expect(request.trackerOrder, 2);
		});

		test('returns failure when repository throws', () async {
			final MockRuleRepository repository = MockRuleRepository();
			when(repository.enableAnchor(any)).thenThrow(
				Exception('enable anchor error')
			);
			final EnableAnchorUseCase useCase = EnableAnchorUseCase(repository);

			final result = await useCase.run(
				const EnableAnchorParams(
					unitTrackerIntegrationCode: 'unit-1',
					tolerance: 100,
					typeUnitTracker: 1,
					trackerOrder: 2
				)
			);

			expect(result.isLeft(), true);
			result.fold(
				(failure) => expect(failure.message, contains('enable anchor error')),
				(_) => fail('Expected failure')
			);
		});
	});

	group('DisableAnchorUseCase', () {
		test('returns disabled result and maps params to request', () async {
			final MockRuleRepository repository = MockRuleRepository();
			when(repository.disableAnchor(any)).thenAnswer((_) async => true);
			final DisableAnchorUseCase useCase = DisableAnchorUseCase(repository);

			final result = await useCase.run(
				const DisableAnchorParams(
					unitTrackerIntegrationCode: 'unit-1',
					typeUnitTracker: 1,
					trackerOrder: 2
				)
			);

			expect(result.isRight(), true);
			result.fold(
				(_) => fail('Expected success'),
				(disabled) => expect(disabled, true)
			);
			final DisableAnchorRequest request = verify(
				repository.disableAnchor(captureAny)
			).captured.single as DisableAnchorRequest;
			expect(request.unitTrackerIntegrationCode, 'unit-1');
			expect(request.typeUnitTracker, 1);
			expect(request.trackerOrder, 2);
		});

		test('returns failure when repository throws', () async {
			final MockRuleRepository repository = MockRuleRepository();
			when(repository.disableAnchor(any)).thenThrow(
				Exception('disable anchor error')
			);
			final DisableAnchorUseCase useCase = DisableAnchorUseCase(repository);

			final result = await useCase.run(
				const DisableAnchorParams(
					unitTrackerIntegrationCode: 'unit-1',
					typeUnitTracker: 1,
					trackerOrder: 2
				)
			);

			expect(result.isLeft(), true);
			result.fold(
				(failure) => expect(failure.message, contains('disable anchor error')),
				(_) => fail('Expected failure')
			);
		});
	});
}
