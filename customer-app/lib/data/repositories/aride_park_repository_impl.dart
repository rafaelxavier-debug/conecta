import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/aride_park_benefits.dart';
import 'package:aride/domain/repositories/aride_park_repository.dart';
import 'package:aride/domain/constants/string_constants.dart';

class ArideParkRepositoryImpl implements ArideParkRepository {
	static const String _urlProducts = 'v1/products/';

	final DioApiClient _client;

	ArideParkRepositoryImpl(this._client);

	@override
	Future<List<ArideParkBenefits>> getArikeParkBenefictsList() async {
		final response = await _client.get(
			'$_urlProducts${StringConstants.productHashId}'
		);

		if (response.statusCode == 200) {
			return _parseBenefits(response.data);
		}

		throw Exception(
			'Invalid response from server (Status ${response.statusCode})',
		);
	}

	List<ArideParkBenefits> _parseBenefits(dynamic data) {
		if (data is Map<String, dynamic> && data.containsKey('data') &&
			data['data'] is Map<String, dynamic> && data['data'].containsKey('cover')
		) {
			final list = data['data']['cover'];

			if (list is List) {
				return list
					.map((item) => ArideParkBenefits.fromJson(item as Map<String, dynamic>))
					.toList();
			}
		}

		throw Exception('Unexpected response format');
	}
}
