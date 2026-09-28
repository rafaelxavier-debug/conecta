import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'package:aride/app/config/api_urls.dart';
import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/data/network/validators/token_validator.dart';
import 'package:aride/domain/enums/environment.dart';

DioApiClient buildFakeDioApiClient(FakeHttpClientAdapter adapter) {
	final DioApiClient client = DioApiClient(
		baseUrl: ApiUrls.fromEnvironment(Environment.homolog).trackingApiUrl,
		tokenProvider: TokenProvider(
			validator: TokenValidator(),
			getSessionBuilder: () => throw UnimplementedError(),
			refreshTokenBuilder: () => throw UnimplementedError(),
			generateClientCredentialBuilder: () => throw UnimplementedError(),
			logoutUserBuilder: () => throw UnimplementedError()
		)
	);
	client.dio.interceptors.clear();
	client.dio.options.validateStatus = (_) => true;
	client.dio.httpClientAdapter = adapter;

	return client;
}

class FakeHttpClientAdapter implements HttpClientAdapter {
	final Map<String, dynamic> response;
	final int statusCode;

	RequestOptions? lastOptions;

	FakeHttpClientAdapter(
		this.response, {
		this.statusCode = 200
	});

	@override
	Future<ResponseBody> fetch(
		RequestOptions options,
		Stream<Uint8List>? requestStream,
		Future<void>? cancelFuture
	) async {
		lastOptions = options;

		return ResponseBody.fromString(
			jsonEncode(response),
			statusCode,
			headers: {
				Headers.contentTypeHeader: [Headers.jsonContentType]
			}
		);
	}

	@override
	void close({bool force = false}) {}
}
