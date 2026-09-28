import 'dart:developer' as developer;

import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
	final FirebaseAnalytics _analytics;

	AnalyticsService(this._analytics);

	Future<void> logEvent({
		required String name,
		Map<String, Object>? parameters
	}) async {
		try {
			await _analytics.logEvent(
				name: name,
				parameters: parameters
			);
		} catch (error, stackTrace) {
			developer.log(
				'Falha ao registrar evento no Analytics: $name',
				name: 'AnalyticsService',
				error: error,
				stackTrace: stackTrace
			);
		}
	}
}
