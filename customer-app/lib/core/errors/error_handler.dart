import 'package:aride/core/errors/failures/session_expired_failure.dart';
import 'package:dio/dio.dart';

import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/network_failure.dart';
import 'package:aride/core/errors/failures/server_failure.dart';
import 'package:aride/core/errors/failures/unknown_failure.dart';

class ErrorHandler {
	static Failure handle(dynamic error) {
		if (error is Failure) return error;

		if (error is DioException) {
			if (error.error != null && error.error is SessionExpiredFailure) {
				return SessionExpiredFailure();
			}

			if (error.type == DioExceptionType.connectionError ||
				error.type == DioExceptionType.connectionTimeout ||
				error.type == DioExceptionType.receiveTimeout
			) {
				return NetworkFailure('Server connection failure');
			}

			final int? statusCode = error.response?.statusCode;
			final String message = (error.response?.data is Map && error.response?.data['errors'] is Map) ? 
				error.response?.data['errors']['message']?.toString() ?? 'Server error' : 
				'Server error';

			return ServerFailure(message, statusCode?.toString());
		}

		return UnknownFailure(error.toString());
	}
}
