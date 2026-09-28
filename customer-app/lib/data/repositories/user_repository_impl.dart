import 'package:aride/core/errors/failures/auth_failure.dart';
import 'package:aride/core/extensions/error_data_extension.dart';

import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
	static const String _urlRegister = 'v2/users',
		_urlRegisterDeviceToken = 'v2/token-device';

	final DioApiClient _client;
	final String _realm, _clientId;

	UserRepositoryImpl(
		this._client,
		this._realm,
		this._clientId
	);

	@override
	Future<AuthSession> registerUser(Map<String, dynamic> userData) async {
		final response = await _client.post(
			_urlRegister,
			data: {
				'realm': _realm,
				'client_id': _clientId,
				...userData
			}
		);

		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			return AuthSession.fromJson(data['data']);
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw AuthFailure(error.message, error.code);
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<void> registerDeviceToken(String token) async {
		final response = await _client.put(
			_urlRegisterDeviceToken,
			data: {
				'token': token
			}
		);

		if (response.statusCode == 200) {
			final data = response.data as Map<String, dynamic>?;

			if (data != null && data.containsKey('errors')) {
				final ({ String code, String message }) error = data.getErrorData;
				throw AuthFailure(error.code, error.message);
			}

			return;
		}

		throw Exception('Invalid response from server');
	}
}
