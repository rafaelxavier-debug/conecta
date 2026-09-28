import 'package:shared_preferences/shared_preferences.dart';

import 'package:aride/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
	static const String _keyOnboarding = 'onboarding_completed';

	final SharedPreferences _preferences;

	OnboardingRepositoryImpl(this._preferences);

	@override
	Future<bool> isOnboardingCompleted() async {
		return _preferences.getBool(_keyOnboarding) ?? false;
	}

	@override
	Future<bool> completeOnboarding() async {
		return await _preferences.setBool(_keyOnboarding, true);
	}
}
