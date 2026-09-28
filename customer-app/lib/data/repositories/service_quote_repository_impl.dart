import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/entities/service_quote_decision.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';

class ServiceQuoteRepositoryImpl implements ServiceQuoteRepository {
	static const String _urlQuotes = 'v1/app/orcamentos';

	final DioApiClient _client;

	ServiceQuoteRepositoryImpl(this._client);

	@override
	Future<List<ServiceQuote>> getQuotes() async {
		final response = await _client.get(_urlQuotes);
		final dynamic list = _data(response.statusCode, response.data);

		if (list is! List) {
			throw Exception('Unexpected response format');
		}

		return list
			.whereType<Map<String, dynamic>>()
			.map(ServiceQuote.fromJson)
			.toList();
	}

	dynamic _data(int? statusCode, dynamic body) {
		if (statusCode == 200 && body.containsKey('data')) {
			return body['data'];
		}

		throw Exception('Invalid response from server (Status $statusCode)');
	}

	@override
	Future<ServiceQuote> getQuote(String quoteId) async {
		final response = await _client.get('$_urlQuotes/$quoteId');

		return _quoteFrom(response.statusCode, response.data);
	}

	ServiceQuote _quoteFrom(int? statusCode, dynamic body) {
		final dynamic data = _data(statusCode, body);

		if (data is! Map<String, dynamic>) {
			throw Exception('Unexpected response format');
		}

		return ServiceQuote.fromJson(data);
	}

	@override
	Future<ServiceQuote> decide({
		required String quoteId,
		required ServiceQuoteDecision decision
	}) async {
		final response = await _client.patch(
			'$_urlQuotes/$quoteId',
			data: decision.toJson()
		);

		return _quoteFrom(response.statusCode, response.data);
	}
}
