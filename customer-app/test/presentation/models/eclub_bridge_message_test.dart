import 'package:flutter_test/flutter_test.dart';

import 'package:aride/presentation/enums/eclub_bridge_event.dart';
import 'package:aride/presentation/models/eclub_bridge_message.dart';

void main() {
	group('EClubBridgeMessage.parse', () {
		test('parses authenticated event with userRef', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_AUTHENTICATED","data":{"userRef":"abc-123"}}'
			);

			expect(message, isNotNull);
			expect(message!.event, EClubBridgeEvent.authenticated);
			expect(message.data['userRef'], 'abc-123');
		});

		test('parses navigate back event without data', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_NAVIGATE_BACK_TO_SUPER_APP"}'
			);

			expect(message, isNotNull);
			expect(message!.event, EClubBridgeEvent.navigateBack);
			expect(message.data, isEmpty);
		});

		test('parses auth failed event exposing error description and code', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_AUTH_FAILED","data":{"error":"Token expirado","code":"EXPIRED"}}'
			);

			expect(message, isNotNull);
			expect(message!.event, EClubBridgeEvent.authFailed);
			expect(message.errorDescription, 'Token expirado');
			expect(message.errorCode, 'EXPIRED');
		});

		test('parses generic error event exposing message as error description', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_ERROR","data":{"message":"Falha critica"}}'
			);

			expect(message, isNotNull);
			expect(message!.event, EClubBridgeEvent.error);
			expect(message.errorDescription, 'Falha critica');
			expect(message.errorCode, isNull);
		});

		test('returns null for message with unknown source', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"other-bridge","name":"ECLUB_AUTHENTICATED"}'
			);

			expect(message, isNull);
		});

		test('returns null for message without source', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"name":"ECLUB_AUTHENTICATED"}'
			);

			expect(message, isNull);
		});

		test('returns null for unknown event name', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_READY"}'
			);

			expect(message, isNull);
		});

		test('returns null for invalid json', () {
			expect(EClubBridgeMessage.parse('not json'), isNull);
		});

		test('returns null for json that is not an object', () {
			expect(EClubBridgeMessage.parse('[1,2,3]'), isNull);
		});

		test('ignores data with non string values without throwing', () {
			final EClubBridgeMessage? message = EClubBridgeMessage.parse(
				'{"source":"host-eclub-bridge","name":"ECLUB_ERROR","data":{"message":42}}'
			);

			expect(message, isNotNull);
			expect(message!.errorDescription, isNull);
		});
	});
}
