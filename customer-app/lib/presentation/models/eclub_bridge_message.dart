import 'dart:convert';

import 'package:aride/presentation/enums/eclub_bridge_event.dart';

class EClubBridgeMessage {
	static const String _source = 'host-eclub-bridge';

	final EClubBridgeEvent event;
	final Map<String, dynamic> data;

	const EClubBridgeMessage._({required this.event, required this.data});

	String? get errorDescription {
		final Object? description = data['error'] ?? data['message'];

		return (description is String) ? description : null;
	}

	String? get errorCode {
		final Object? code = data['code'];

		return (code is String) ? code : null;
	}

	static EClubBridgeMessage? parse(String raw) {
		final Object? decoded = _decode(raw);
		if (decoded is! Map<String, dynamic>) return null;

		if (decoded['source'] != _source) return null;

		final Object? name = decoded['name'];
		if (name is! String) return null;

		final EClubBridgeEvent? event = EClubBridgeEvent.fromName(name);
		if (event == null) return null;

		final Object? data = decoded['data'];

		return EClubBridgeMessage._(
			event: event,
			data: (data is Map<String, dynamic>) ? data : const {}
		);
	}

	static Object? _decode(String raw) {
		try {
			return jsonDecode(raw);
		} on FormatException {
			return null;
		}
	}
}
