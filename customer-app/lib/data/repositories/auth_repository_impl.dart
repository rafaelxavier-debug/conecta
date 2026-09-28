import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:aride/core/errors/failures/auth_failure.dart';
import 'package:aride/core/extensions/error_data_extension.dart';

import 'package:aride/data/network/dio_api_client.dart';

import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/entities/auth_session.dart';

class AuthRepositoryImpl implements AuthRepository {
	static const String _urlLogin = 'v2/auth/login',
		_urlRefreshToken = 'v2/auth/refresh',
		_urlSendResetPassword = 'v2/auth/send-reset-password',
		_urlClientCredential = 'v2/auth/client-credential',
		_urlLogout = 'v2/auth/logout';

	static const String _keyAccessToken = 'access_token',
		_keyRefreshToken = 'refresh_token',
		_keyExpiresAt = 'expires_at',
		_keyRefreshExpiresAt = 'refresh_expires_at',
		_keyIsClientCredential = 'is_client_credential',
		_keyLoginEmail = 'login_email', 
		_keyRememberMe = 'remember_me';


	final DioApiClient _client;
	final SharedPreferences _preferences;
	final String _realm, _clientId;

	AuthRepositoryImpl(this._client, this._preferences, this._realm, this._clientId);

	@override
	Future<AuthSession> login(String username, String password) async {
		final response = await _client.post(
			_urlLogin,
			data: {
				'realm': _realm,
				'clientId': _clientId,
				'username': username,
				'password': password
			}
		);
		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			final Map<String, dynamic> responseData = data['data'] as Map<String, dynamic>;

			return AuthSession.fromJson(responseData);
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw AuthFailure(error.message, error.code);
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<AuthSession> generateClientCredential() async {
		final response = await _client.post(
			_urlClientCredential,
			data: {
				'realm': _realm,
				'clientId': _clientId
			},
			skipAuthCheck: true
		);
		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			final Map<String, dynamic> responseData = data['data'] as Map<String, dynamic>;

			return AuthSession.fromJson(responseData);
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw AuthFailure(error.message, error.code);
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<AuthSession> refreshToken(String refreshToken) async {
		final response = await _client.post(
			_urlRefreshToken,
			data: {
				'realm': _realm,
				'clientId': _clientId,
				'refreshToken': refreshToken,
			},
			skipAuthCheck: true
		);
		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			final Map<String, dynamic> responseData = data['data'] as Map<String, dynamic>;

			return AuthSession.fromJson(responseData);
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw AuthFailure(error.message, error.code);
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<AuthTokens?> getTokens() async {
		final String? accessToken = _preferences.getString(_keyAccessToken),
			refreshToken = _preferences.getString(_keyRefreshToken);

		final int? expiresAt = _preferences.getInt(_keyExpiresAt),
			refreshExpiresAt = _preferences.getInt(_keyRefreshExpiresAt);
		
		final bool? isClientCredential = _preferences.getBool(_keyIsClientCredential);

		if (accessToken == null || refreshToken == null ||
			expiresAt == null || refreshExpiresAt == null || 
			isClientCredential == null
		) {
			return null;
		}

		return AuthTokens(
			accessToken: accessToken,
			refreshToken: refreshToken,
			expiresAt: expiresAt,
			refreshExpiresAt: refreshExpiresAt,
			isClientCredential: isClientCredential
		);
	}

	@override
	Future<Unit> saveTokens(AuthTokens tokens) async {
		await _preferences.setString(_keyAccessToken, tokens.accessToken);
		await _preferences.setString(_keyRefreshToken, tokens.refreshToken);
		await _preferences.setInt(_keyExpiresAt, tokens.expiresAt);
		await _preferences.setInt(_keyRefreshExpiresAt, tokens.refreshExpiresAt);
		await _preferences.setBool(_keyIsClientCredential, tokens.isClientCredential);

		return unit;
	}

	@override
	Future<Unit> saveLoginEmail(String email) async {
		await _preferences.setString(_keyLoginEmail, email);

		return unit;
	}

	@override
	Future<String?> getLastLoginEmail() async {
		return _preferences.getString(_keyLoginEmail);
	}

	@override
	Future<Unit> logout() async {
		final String? refreshToken = _preferences.getString(_keyRefreshToken);

		try {
			final response = await _client.post(
				_urlLogout,
				data: {
					'realm': _realm,
					'clientId': _clientId,
					'refreshToken': refreshToken
				},
				skipAuthCheck: true
			);

			final data = response.data;

			if (data is Map<String, dynamic>) {
				if (data.containsKey('errors')) {
					final ({ String code, String message }) error = data.getErrorData;
					throw AuthFailure(error.code, error.message);
				}
			}
		} catch (error) {
			
			return unit;
		} finally {
			await _clearPreferences();
		}

		return unit;
	}


	Future<void> _clearPreferences() async {
		await _preferences.remove(_keyAccessToken);
		await _preferences.remove(_keyRefreshToken);
		await _preferences.remove(_keyExpiresAt);
		await _preferences.remove(_keyRefreshExpiresAt);
		await _preferences.remove(_keyIsClientCredential);
	}

	@override
	Future<bool> sendResetPassword(String email) async {
		final response = await _client.post(
			_urlSendResetPassword,
			data: {
				'realm': _realm,
				'clientId': _clientId,
				'email': email
			}
		);
		final data = response.data as Map<String, dynamic>;

		if (data.containsKey('data')) {
			return data['data'] as bool;
		}

		if (data.containsKey('errors')) {
			final ({ String code, String message }) error = data.getErrorData;
			throw AuthFailure(error.message, error.code);
		}

		throw Exception('Invalid response from server');
	}

	@override
	Future<Unit> enableRememberMe() async {
		await _preferences.setBool(_keyRememberMe, true);
		
		return unit;
	}

	@override
	Future<Unit> disableRememberMe() async {
		await _preferences.remove(_keyRememberMe);

		return unit;
	}

	@override
	Future<bool> getRememberMe() async {
		return _preferences.getBool(_keyRememberMe) ?? false;
	}
}
