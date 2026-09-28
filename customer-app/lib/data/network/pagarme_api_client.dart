import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class PagarMeApiClient {
	static const String _tag = 'PagarMeApiClient';

	final Dio dio;

	PagarMeApiClient({
		String baseUrl = 'https://api.pagar.me/core/v5/'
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
				'Content-Type': 'application/json'
			}
		)
	) {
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

	Future<Response<T>> post<T>(
		String path, {
		Object? data,
		Map<String, dynamic>? query,
	}) {
		return dio.post<T>(
			path,
			data: data,
			queryParameters: query,
			options: Options(
				validateStatus: (status) => true
			)
		);
	}
}
