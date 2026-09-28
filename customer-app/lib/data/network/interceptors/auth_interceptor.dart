import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:aride/data/network/providers/token_provider.dart';

import 'package:aride/core/errors/failures/session_expired_failure.dart';

class AuthInterceptor extends Interceptor {
	static const String _tag = 'AuthInterceptor',
		_tokenHeader = 'Authorization';

	final TokenProvider _tokenProvider;

	AuthInterceptor({
		required TokenProvider tokenProvider
	}) : _tokenProvider = tokenProvider;

	@override
	Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
		try {
			await _insertBearerToken(options);

			return handler.next(options);
		} on SessionExpiredFailure catch (error) {
			return handler.reject(
				DioException(
					requestOptions: options,
					error: error,
					type: DioExceptionType.badResponse
				)
			);
		} catch (error) {
			if (kDebugMode) log('$_tag: Unknown error - $error');

			return handler.next(options);
		}
	}

	Future<void> _insertBearerToken(RequestOptions options) async {
		final String? accessToken = await _tokenProvider.getValidAccessToken(
			options.extra['skipAuthCheck'] == true
		);

		if (accessToken != null) {
			options.headers[_tokenHeader] = 'Bearer $accessToken';
		} else {
			if (kDebugMode) log('$_tag: No token available');
		}
	}
}
