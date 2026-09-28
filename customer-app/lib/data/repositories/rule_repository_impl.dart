import 'package:aride/data/models/request/disable_anchor_request.dart';
import 'package:aride/data/models/request/enable_anchor_request.dart';
import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/repositories/rule_repository.dart';

class RuleRepositoryImpl implements RuleRepository {
	static const String _urlEnableAnchor = '/v1/Rule/enable-anchor',
		_urlDisableAnchor = '/v1/Rule/disable-anchor';

	final DioApiClient _client;

	RuleRepositoryImpl(this._client);

	@override
	Future<bool> enableAnchor(EnableAnchorRequest request) async {
		final response = await _client.post(
			_urlEnableAnchor,
			data: {
				'unitTrackerIntegrationCode': request.unitTrackerIntegrationCode,
				'tolerance': request.tolerance,
				'typeUnitTracker': request.typeUnitTracker,
				'trackerOrder': request.trackerOrder
			}
		);

		if (response.statusCode == 200) {
			return true;
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<bool> disableAnchor(DisableAnchorRequest request) async {
		final response = await _client.post(
			_urlDisableAnchor,
			data: {
				'unitTrackerIntegrationCode': request.unitTrackerIntegrationCode,
				'typeUnitTracker': request.typeUnitTracker,
				'trackerOrder': request.trackerOrder
			}
		);

		if (response.statusCode == 200) {
			return true;
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}
}
