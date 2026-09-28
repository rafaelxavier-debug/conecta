import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/benefits.dart';
import 'package:aride/domain/repositories/clubs_repository.dart';

class ClubsRepositoryImpl implements ClubsRepository {
	static const String _urlBenefits = 'v1/Clubs/benefit';

	final DioApiClient _client;

	ClubsRepositoryImpl(this._client);

	@override
	Future<List<Benefits>> getBenefits() async {
		final response = await _client.get(
			_urlBenefits
		);
		if (response.statusCode == 200) {
			final data = response.data;

			if (data.containsKey('data')) {
				final list = data['data'];

				if (list is List) {
					return list
						.map((item) => Benefits.fromMap(item as Map<String, dynamic>))
						.toList();
				}

				throw Exception('Unexpected response format');
			}

			return List.empty();
		}

		throw Exception('Invalid response from server');
	}
}
