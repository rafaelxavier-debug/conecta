import 'package:flutter_test/flutter_test.dart';

import 'package:aride/data/models/request/disable_anchor_request.dart';
import 'package:aride/data/models/request/enable_anchor_request.dart';
import 'package:aride/data/repositories/rule_repository_impl.dart';

import '../../helpers/fake_dio_api_client.dart';

void main() {
  group('RuleRepositoryImpl', () {
    test('enableAnchor sends request and returns data', () async {
      final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
        'data': true,
      });
      final RuleRepositoryImpl repository = RuleRepositoryImpl(
        buildFakeDioApiClient(adapter),
      );
      final EnableAnchorRequest request = EnableAnchorRequest(
        unitTrackerIntegrationCode: 'unit-1',
        tolerance: 100,
        typeUnitTracker: 1,
        trackerOrder: 2,
      );

      final bool result = await repository.enableAnchor(request);

      expect(adapter.lastOptions?.method, 'POST');
      expect(adapter.lastOptions?.path, '/v1/Rule/enable-anchor');
      expect(adapter.lastOptions?.data, {
        'unitTrackerIntegrationCode': 'unit-1',
        'tolerance': 100,
        'typeUnitTracker': 1,
        'trackerOrder': 2,
      });
      expect(result, true);
    });

    test('disableAnchor sends request and returns data', () async {
      final FakeHttpClientAdapter adapter = FakeHttpClientAdapter({
        'data': true,
      });
      final RuleRepositoryImpl repository = RuleRepositoryImpl(
        buildFakeDioApiClient(adapter),
      );
      final DisableAnchorRequest request = DisableAnchorRequest(
        unitTrackerIntegrationCode: 'unit-1',
        typeUnitTracker: 1,
        trackerOrder: 2,
      );

      final bool result = await repository.disableAnchor(request);

      expect(adapter.lastOptions?.method, 'POST');
      expect(adapter.lastOptions?.path, '/v1/Rule/disable-anchor');
      expect(adapter.lastOptions?.data, {
        'unitTrackerIntegrationCode': 'unit-1',
        'typeUnitTracker': 1,
        'trackerOrder': 2,
      });
      expect(result, true);
    });

    test('throws exception when status code is invalid', () {
      final FakeHttpClientAdapter adapter = FakeHttpClientAdapter(
        {},
        statusCode: 500,
      );
      final RuleRepositoryImpl repository = RuleRepositoryImpl(
        buildFakeDioApiClient(adapter),
      );
      final DisableAnchorRequest request = DisableAnchorRequest(
        unitTrackerIntegrationCode: 'unit-1',
        typeUnitTracker: 1,
        trackerOrder: 2,
      );

      final Future<bool> future = repository.disableAnchor(request);

      expect(
        future,
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            'Exception: Invalid response from server (Status 500)',
          ),
        ),
      );
    });
  });
}
