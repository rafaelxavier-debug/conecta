import 'package:aride/data/mappers/error_mapper.dart';
import 'package:aride/data/network/pagarme_api_client.dart';
import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/domain/entities/address.dart';

import 'package:aride/domain/entities/credit_card/credit_card_info.dart';
import 'package:aride/domain/entities/credit_card/credit_card_added.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';

class CreditCardRepositoryImpl implements CreditCardRepository {
	final DioApiClient _client;
	final PagarMeApiClient _pagarMeClient;

	static const String _urlCards = 'v2/cards';

	CreditCardRepositoryImpl(this._client, this._pagarMeClient);

	@override
	Future<List<CreditCardInfo>> getListCreditCards() async {
		final response = await _client.get(_urlCards);

		if (response.statusCode == 200) {
			final data = response.data['data'] as List<dynamic>;

			return data
				.map((item) => CreditCardInfo.fromJson(item as Map<String, dynamic>))
				.toList();
		}

		throw Exception('Invalid response from server (Status ${response.statusCode})');
	}

	@override
	Future<bool> deleteCreditCard(String cardId) async {
		final response = await _client.delete('$_urlCards/$cardId');

		final int code = response.statusCode ?? 0;
		if (code == 200 || code == 204) return true;

		final String errorMessage = ErrorMapper.getErrorMessage(
			response.data,
			code
		);

		throw Exception(errorMessage);
	}

	@override
	Future<CreditCardAdded> addCreditCard(
		String appId,
		Map<String, dynamic> params
	) async {
		final response = await _pagarMeClient.post(
			'tokens',
			query: { 'appId': appId },
			data: params
		);

		final int code = response.statusCode ?? 0;
		if (code == 200 || code == 201) {
			if (response.data is Map<String, dynamic>) {
				return CreditCardAdded.fromJson(response.data);
			}
		}

		final String errorMessage = ErrorMapper.getErrorMessage(
			response.data,
			code
		);

		throw Exception(errorMessage);
	}

	@override
	Future<void> saveCard({
		required String cardToken,
		Address? address,
	}) async {
		final response = await _client.post(
			_urlCards,
			data: {
				'card_token': cardToken,
				'address': address?.toJson(),
			},
		);

		final int code = response.statusCode ?? 0;
		if (code == 200 || code == 201) return;

		final String errorMessage = ErrorMapper.getErrorMessage(
			response.data,
			code
		);

		throw Exception(errorMessage);
	}
}
