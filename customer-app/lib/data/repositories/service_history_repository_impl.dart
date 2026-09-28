import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/next_revision.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/domain/entities/service_order_details.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';

class ServiceHistoryRepositoryImpl implements ServiceHistoryRepository {
	static const String _urlHistory = 'v1/app/historico',
		_urlServiceOrder = 'v1/app/ordens-servico',
		_urlVehicles = 'v1/app/veiculos';

	final DioApiClient _client;

	ServiceHistoryRepositoryImpl(this._client);

	@override
	Future<List<ServiceHistoryItem>> getHistory() => _listItems(_urlHistory);

	@override
	Future<List<ServiceHistoryItem>> getOpenServiceOrders() =>
		_listItems(_urlServiceOrder);

	@override
	Future<ServiceOrderDetails> getServiceOrder(String id) async {
		final dynamic data = await _fetchData('$_urlServiceOrder/$id');

		if (data is! Map<String, dynamic>) {
			throw Exception('Unexpected response format');
		}

		return ServiceOrderDetails.fromJson(data);
	}

	@override
	Future<NextRevision> getNextRevision(String vehicleRef) async {
		final dynamic data = await _fetchData(
			'$_urlVehicles/$vehicleRef/proxima-revisao'
		);

		if (data is! Map<String, dynamic>) {
			throw Exception('Unexpected response format');
		}

		return NextRevision.fromJson(data);
	}

	Future<List<ServiceHistoryItem>> _listItems(String url) async {
		final dynamic list = await _fetchData(url);

		if (list is! List) {
			throw Exception('Unexpected response format');
		}

		return list
			.whereType<Map<String, dynamic>>()
			.map(ServiceHistoryItem.fromJson)
			.toList();
	}

	Future<dynamic> _fetchData(String url) async {
		final response = await _client.get(url);

		if (response.statusCode == 200 && response.data.containsKey('data')) {
			return response.data['data'];
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}
}
