import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/repositories/store_repository.dart';

class StoreRepositoryImpl implements StoreRepository {
	static const String _urlStore = 'v2/points-of-sale';
	final String bussinessPartnerId;
	final DioApiClient _client;

	StoreRepositoryImpl(this._client, this.bussinessPartnerId);

	@override
	Future<List<Store>> getStoreList() async {
		
		final response = await _client.get(
			_urlStore,
			query: {
				'business_partner_id': bussinessPartnerId,
				'type_ids': [1,2,3,4,5]
			}
		);
		if (response.statusCode == 200) {
			final data = response.data;

			if (data.containsKey('data')) {
				final list = data['data'];

				if (list is List) {
					return list
						.map((item) => Store.fromJson(item as Map<String, dynamic>))
						.toList();
				}

				throw Exception('Unexpected response format');
			}

			return List.empty();
		}

		throw Exception('Invalid response from server');
	}
}
