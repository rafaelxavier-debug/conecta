import 'dart:convert';

class JwtDecoderUtils {
	static String getFirstLetter(String token) {
		final givenName = _getGivenName(token);
		if (givenName.isEmpty) return '';
		
		return givenName[0].toUpperCase();
	}

	static String _getGivenName(String token) {
		final Map<String, dynamic>? payload = _decodePayload(token);
		if (payload == null) return '';

		return payload['given_name'] ?? '';
	}

	static Map<String, dynamic>? _decodePayload(String token) {
		try {
			final List<String> parts = token.split('.');
			if (parts.length != 3) return null;

			final String payloadBase64 = parts[1]
				.replaceAll('-', '+')
				.replaceAll('_', '/');

			final String normalized = base64.normalize(payloadBase64),
				payloadString = utf8.decode(base64.decode(normalized));

			return json.decode(payloadString) as Map<String, dynamic>;
		} catch (_) {
			return null;
		}
	}
}
