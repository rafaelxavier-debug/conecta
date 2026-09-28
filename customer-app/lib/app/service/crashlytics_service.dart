import 'dart:developer' as developer;

import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class CrashlyticsService {
	static final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

	static Future<void> setUserId(String userId) async {
		try {
			await _crashlytics.setUserIdentifier(userId);
		} catch (e, st) {
			developer.log(
				'Falha ao definir ID do usuario no Crashlytics: $userId',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<void> setCustomKey(String key, dynamic value) async {
		try {
			await _crashlytics.setCustomKey(key, value);
		} catch (e, st) {
			developer.log(
				'Falha ao definir chave customizada no Crashlytics: $key = $value',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<void> setCustomKeys(Map<String, dynamic> keys) async {
		try {
			for (final entry in keys.entries) {
				await _crashlytics.setCustomKey(entry.key, entry.value);
			}
		} catch (e, st) {
			developer.log(
				'Falha ao definir multiplas chaves no Crashlytics: ${keys.keys.join(", ")}',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<void> recordError(
		dynamic exception,
		StackTrace? stackTrace, {
		String? reason,
		bool fatal = false,
	}) async {
		try {
			await _crashlytics.recordError(
				exception,
				stackTrace,
				reason: reason,
				fatal: fatal
			);
		} catch (e, st) {
			developer.log(
				'Falha ao registrar erro no Crashlytics${reason != null ? ': $reason' : ''}',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static void log(String message) {
		try {
			_crashlytics.log(message);
		} catch (e, st) {
			developer.log(
				'Falha ao registrar log no Crashlytics: $message',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<void> sendUnsentReports() async {
		try {
			await _crashlytics.sendUnsentReports();
		} catch (e, st) {
			developer.log(
				'Falha ao enviar relatorios nao enviados do Crashlytics',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<void> deleteUnsentReports() async {
		try {
			await _crashlytics.deleteUnsentReports();
		} catch (e, st) {
			developer.log(
				'Falha ao deletar relatorios nao enviados do Crashlytics',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}

	static Future<bool> checkForUnsentReports() async {
		try {
			final bool hasReports = await _crashlytics.checkForUnsentReports();

			return hasReports;
		} catch (e, st) {
			developer.log(
				'Falha ao verificar relatorios nao enviados do Crashlytics',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);

			return false;
		}
	}

	static Future<void> setCrashlyticsCollectionEnabled(bool enabled) async {
		try {
			await _crashlytics.setCrashlyticsCollectionEnabled(enabled);
		} catch (e, st) {
			developer.log(
				'Falha ao ${enabled ? 'ativar' : 'desativar'} coleta do Crashlytics',
				name: 'CrashlyticsService',
				error: e,
				stackTrace: st
			);
		}
	}
}
