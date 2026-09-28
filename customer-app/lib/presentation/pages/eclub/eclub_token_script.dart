import 'dart:convert';

class EClubTokenScript {
	static String build(String token) {
		final String encodedToken = jsonEncode(token);

		return '''
(function () {
	if (window.__eclubTokenDelivered) return;

	if (typeof window.receiveHostToken === 'function') {
		window.__eclubTokenDelivered = true;
		window.receiveHostToken($encodedToken);
	}
})();
''';
	}
}
