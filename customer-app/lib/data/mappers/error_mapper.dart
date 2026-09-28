class ErrorMapper {
	static String getErrorMessage(dynamic data, int code) {
		if (data is Map<String, dynamic>) {
			if (data.containsKey('notifications')) {
				final dynamic notifications = data['notifications'];

				if (notifications is List && notifications.isNotEmpty) {
					final dynamic message = notifications.first['message'];

					return _normalizeMessage(message);
				}
			}

			if (data.containsKey('errors')) {
				final dynamic errors = data['errors'];
				final String? firstError = _firstErrorFromErrors(errors);

				if (firstError != null) {
					return firstError.trim();
				}
			}

			if (data.containsKey('message') && data['message'] is String) {
				return data['message'].trim();
			}
		}

		if (data is String) {
			return data.trim();
		}

		return 'Invalid response from Pagar.me (Status $code)';
	}

	static String _normalizeMessage(dynamic message) {
		if (message is String) {
			return message.trim();
		}
		if (message != null) {
			return message.toString().trim();
		}

		return 'An unknown error occurred.';
	}

	static String? _firstErrorFromErrors(dynamic errors) {
		if (errors is Map) {
			for (final entry in errors.entries) {
				final dynamic errorValue = entry.value;

				if (errorValue is List && errorValue.isNotEmpty) {
					final dynamic first = errorValue.first;

					if (first is String) return first.trim();
					if (first != null) return first.toString();
				}

				if (errorValue is String) return errorValue.trim();

				if (errorValue is Map) {
					final dynamic nested = _firstErrorFromErrors(errorValue);

					if (nested != null) return nested.trim();
				}
			}
		}

		return null;
	}
}
