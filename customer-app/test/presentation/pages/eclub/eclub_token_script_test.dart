import 'package:flutter_test/flutter_test.dart';

import 'package:aride/presentation/pages/eclub/eclub_token_script.dart';

void main() {
	group('EClubTokenScript.build', () {
		test('delivers the token through receiveHostToken', () {
			final String script = EClubTokenScript.build('abc.def.ghi');

			expect(script, contains('window.receiveHostToken'));
			expect(script, contains('"abc.def.ghi"'));
		});

		test('escapes tokens with special characters', () {
			final String script = EClubTokenScript.build('a"b\\c');

			expect(script, contains(r'"a\"b\\c"'));
		});

		test('delivers only once per page', () {
			final String script = EClubTokenScript.build('token');

			expect(script, contains('__eclubTokenDelivered'));
		});

		test('does nothing when the page does not expose the receiver', () {
			final String script = EClubTokenScript.build('token');

			expect(script, contains("typeof window.receiveHostToken === 'function'"));
		});
	});
}
