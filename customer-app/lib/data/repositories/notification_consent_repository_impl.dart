import 'package:shared_preferences/shared_preferences.dart';

import 'package:aride/domain/repositories/notification_consent_repository.dart';

class NotificationConsentRepositoryImpl implements NotificationConsentRepository {
	static const String _keyPrefix = 'notification_consent_shown';

	final SharedPreferences _preferences;

	NotificationConsentRepositoryImpl(this._preferences);

	String _buildKey(String userId) => '${_keyPrefix}_$userId';

	@override
	Future<bool> hasNotificationConsentBeenShown(String userId) async {
		return _preferences.getBool(_buildKey(userId)) ?? false;
	}

	@override
	Future<bool> markNotificationConsentAsShown(String userId) async {
		return await _preferences.setBool(_buildKey(userId), true);
	}
}
