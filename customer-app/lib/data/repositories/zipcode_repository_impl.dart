import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/domain/entities/zipcode_address.dart';
import 'package:aride/domain/repositories/zipcode_repository.dart';

class ZipCodeRepositoryImpl extends ZipCodeRepository {
	static const String _urlZipCodes = 'v1/zipcodes';

	final DioApiClient _client;

	ZipCodeRepositoryImpl(this._client);

	@override
	Future<ZipCodeAddress> getZipCode(String zipcode) async {
		final response = await _client.get(
			_urlZipCodes,
			query: {'zipcode': zipcode},
		);

		final int code = response.statusCode ?? 0;

		final dynamic raw = response.data;
		final Map<String, dynamic> data = raw is Map<String, dynamic> ? 
			raw : 
			<String, dynamic>{};

		if (code < 200 || code >= 300) {
			throw Exception(_extractZipErrorMessage(data) ?? 'Erro ao buscar CEP (Status $code)');
		}

		final String? notificationMessage = _extractZipErrorMessage(data);
		if (notificationMessage != null && notificationMessage.isNotEmpty) {
			throw Exception(notificationMessage);
		}

		final Map<String, dynamic> body = (data['data'] is Map<String, dynamic>) ? 
			data['data'] as Map<String, dynamic> : 
			<String, dynamic>{};

		return ZipCodeAddress.fromJson(body);
	}

	String? _extractZipErrorMessage(Map<String, dynamic> data) {
		final dynamic notifications = data['notifications'];

		if (notifications is List && notifications.isNotEmpty) {
			final dynamic first = notifications.first;

			if (first is Map<String, dynamic>) {
				final dynamic msg = first['message'];
				if (msg is String) return msg.trim();
				if (msg != null) return msg.toString().trim();
			}
		}

		final dynamic message = data['message'];
		if (message is String && message.trim().isNotEmpty) {
			return message.trim();
		}

		return null;
	}
}
