import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/session_expired_failure.dart';

import 'package:aride/data/network/validators/token_validator.dart';

import 'package:aride/domain/entities/auth_tokens.dart';
import 'package:aride/domain/entities/auth_session.dart';
import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/auth/refresh_token_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';
import 'package:aride/domain/usecases/usecase.dart';

class TokenProvider {
	static const String _tag = 'TokenProvider';

	final TokenValidator _validator;
	final GetSessionUseCase Function() _getSession;
	final RefreshTokenUseCase Function() _refreshToken;
	final GenerateClientCredentialUseCase Function() _generateClientCredential;
	final LogoutUserUseCase Function() _logoutUser;

	Future<String?>? _refreshingFuture;

	TokenProvider({
		required TokenValidator validator,
		required GetSessionUseCase Function() getSessionBuilder,
		required RefreshTokenUseCase Function() refreshTokenBuilder,
		required GenerateClientCredentialUseCase Function() generateClientCredentialBuilder,
		required LogoutUserUseCase Function() logoutUserBuilder
	}) : _validator = validator,
        _getSession = getSessionBuilder,
        _refreshToken = refreshTokenBuilder,
        _generateClientCredential = generateClientCredentialBuilder,
        _logoutUser = logoutUserBuilder;

	Future<String?> getValidAccessToken(bool skipAuthCheck) async {
		final AuthTokens? authTokens = await _loadSession();
		if (authTokens == null) return null;

		if (skipAuthCheck) return null;

		if (_validator.isAccessTokenValid(authTokens.expiresAt)) {
			return authTokens.accessToken;
		}

		_refreshingFuture ??= _handleTokenRefresh(authTokens);

		try {
			return await _refreshingFuture;
		} on SessionExpiredFailure {
			rethrow;
		} finally {
			_refreshingFuture = null;
		}
	}

	Future<AuthTokens?> _loadSession() async {
		final Either<Failure, AuthTokens?> result = await _getSession().run(NoParams());

		return result.fold(
			(failure) {
				_log('$_tag: No valid session: ${failure.message}');

				return null;
			},
			(tokens) => tokens
		);
	}

	Future<String?> _handleTokenRefresh(AuthTokens authTokens) async {
		if (_validator.isRefreshTokenValid(authTokens.refreshExpiresAt)) {
			return await _refreshAccessToken();
		}
		if (authTokens.isClientCredential) {
			return await _generateClientCredentialToken();
		}

		await _logoutUser().run(NoParams());
		await _generateClientCredentialToken();

		throw SessionExpiredFailure();
	}

	Future<String?> _refreshAccessToken() async {
		final Either<Failure, AuthSession> result = await _refreshToken().run(NoParams());

		return result.fold(
			(failure) {
				_log('$_tag: Failed to refresh token: ${failure.message}');

				return null;
			},
			(session) => session.accessToken
		);
	}

	Future<String?> _generateClientCredentialToken() async {
		final Either<Failure, AuthSession> result = await _generateClientCredential().run(NoParams());

		return result.fold(
			(failure) {
				_log('Failed to generate client credential: ${failure.message}');

				return null;
			},
			(session) => session.accessToken
		);
	}

	void _log(String message) {
		if (kDebugMode) {
			log('$_tag: $message');
		}
	}
}
