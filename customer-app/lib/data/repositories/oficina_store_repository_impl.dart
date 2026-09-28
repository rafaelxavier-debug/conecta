import 'package:aride/core/extensions/safe_parsing_extension.dart';

import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/store_service.dart';
import 'package:aride/domain/entities/social_media.dart';
import 'package:aride/domain/entities/opening_hours.dart';
import 'package:aride/domain/repositories/oficina_store_repository.dart';

import 'package:aride/presentation/enums/store_type.dart';

class OficinaStoreRepositoryImpl implements OficinaStoreRepository {
	static const String _urlStores = 'v1/app/lojas';

	final DioApiClient _client;

	OficinaStoreRepositoryImpl(this._client);

	@override
	Future<List<Store>> getOficinaStores() async {
		final response = await _client.get(_urlStores, skipAuthCheck: true);

		if (response.statusCode == 200 && response.data.containsKey('data')) {
			final list = response.data['data'];

			if (list is List) {
				return list
					.map((item) => _mapStore(item as Map<String, dynamic>))
					.toList();
			}

			throw Exception('Unexpected response format');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	Store _mapStore(Map<String, dynamic> json) {
		final String endereco = json.getString('endereco');
		final String cidade = json.getString('cidade');
		final String address = [endereco, cidade]
			.where((part) => part.isNotEmpty)
			.join(' - ');

		return Store(
			id: json.getString('id'),
			tradeName: json.getString('nome'),
			address: address,
			landmark: json.getString('descricao'),
			phone: json.getString('telefone'),
			whatsApp: json.getString('telefone'),
			socialMedia: SocialMedia(instagram: ''),
			openingHours: OpeningHours(
				monday: '',
				tuesday: '',
				wednesday: '',
				thursday: '',
				friday: '',
				saturday: '',
				sunday: ''
			),
			type: StoreType.unknown
		);
	}

	@override
	Future<List<StoreService>> getStoreServices(String storeId) async {
		final response = await _client.get(
			'$_urlStores/$storeId/servicos',
			skipAuthCheck: true
		);

		if (response.statusCode == 200 && response.data.containsKey('data')) {
			final dynamic list = response.data['data'];

			if (list is List) {
				return list
					.whereType<Map<String, dynamic>>()
					.map(StoreService.fromJson)
					.toList();
			}

			throw Exception('Unexpected response format');
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}
}
