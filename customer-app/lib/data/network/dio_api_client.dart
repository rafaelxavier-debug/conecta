import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/data/network/interceptors/auth_interceptor.dart';

class DioApiClient {
	static const String _tag = 'DioApiClient';

	final Dio dio;

	DioApiClient({
		required String baseUrl,
		required TokenProvider tokenProvider,
		Map<String, dynamic>? extraHeaders
	}) : dio = Dio(
		BaseOptions(
			baseUrl: baseUrl,
			connectTimeout: const Duration(seconds: 10),
			receiveTimeout: const Duration(seconds: 15),
			responseType: ResponseType.json,
			headers: {
				'User-Agent':
					'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
				'Accept': 'application/json',
				'Accept-Language': 'pt-BR,pt;q=0.9,en-US;q=0.8,en;q=0.7',
				...?extraHeaders
			}
		)
	) {
		dio.interceptors.add(
			AuthInterceptor(
				tokenProvider: tokenProvider
			)
		);

		if (kDebugMode) {
			dio.interceptors.add(
				LogInterceptor(
					requestBody: true,
					responseBody: true
				)
			);
		}

		dio.interceptors.add(
			InterceptorsWrapper(
				onRequest: (options, handler) {
					return handler.next(options);
				},
				onResponse: (response, handler) {
					if (kDebugMode) {
						log('$_tag: Response data type: ${response.data.runtimeType}');
						log('$_tag: Response status code: ${response.statusCode}');
					}

					return handler.next(response);
				},
				onError: (error, handler) {
					if (kDebugMode) {
						log('$_tag: Error type: ${error.type}');
						log('$_tag: Error message: ${error.message}');

						if (error.response != null) {
							log('$_tag: Error response data: ${error.response?.data}');
						}
					}

					return handler.next(error);
				}
			)
		);
	}

	Future<Response<T>> get<T>(
		String path, {
		Map<String, dynamic>? query,
		bool skipAuthCheck = false
	}) {
		return dio.get<T>(
			path,
			queryParameters: query,
			options: _buildOptions(skipAuthCheck)
		);
	}

	Future<Response<T>> post<T>(
		String path, {
		Object? data,
		bool skipAuthCheck = false
	}) {
		return dio.post<T>(
			path,
			data: data,
			options: _buildOptions(skipAuthCheck)
		);
	}

	Future<Response<T>> put<T>(
		String path, {
		Object? data,
		bool skipAuthCheck = false
	}) {
		return dio.put<T>(
			path,
			data: data,
			options: _buildOptions(skipAuthCheck)
		);
	}

	Future<Response<T>> delete<T>(
		String path, {
		Object? data,
		bool skipAuthCheck = false
	}) {
		return dio.delete<T>(
			path,
			data: data,
			options: _buildOptions(skipAuthCheck)
		);
	}

	Future<Response<T>> patch<T>(
		String path, {
		Object? data,
		bool skipAuthCheck = false,
	}) {
		return dio.patch<T>(
			path,
			data: data,
			options: _buildOptions(skipAuthCheck)
		);
	}


	Options _buildOptions(bool skipAuthCheck) {
		return Options(
			extra: { 'skipAuthCheck': skipAuthCheck },
			validateStatus: skipAuthCheck ? (_) => true : null
		);
	}
}
