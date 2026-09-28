import 'package:flutter/material.dart';

import 'package:aride/app/theme/installment_colors.dart';
import 'package:aride/app/config/api_urls.dart';

import 'package:aride/domain/enums/environment.dart';
import 'package:aride/domain/entities/support/support.dart';

abstract class AppConfig {
	final Environment _environment;

	const AppConfig(this._environment);

	Environment get environment => _environment;

	String get appName;
	ApiUrls get apiUrls => ApiUrls.fromEnvironment(environment);
	String get apiUrl => apiUrls.apiUrl;
	String get trackingApiUrl => apiUrls.trackingApiUrl;
	String get oficinaApiUrl;
	String get marketingApiUrl;
	String get realm;
	String get clientId;
	String get assetsPath;
	String get logoPath;
	String get logoBlackPath;
	String get manufacturerId;
	String get bussinessPartnerId;
	String get pagarMeAppId;
	String get website;

	ThemeData get theme;

	List<Locale> get supportedLocales;
	List<String> get notificationTopics;

	Color get primaryColor;
	Color get primaryColorLight;
	Color get primaryColorMedium;
	Color get primaryColorDark;
	Color get backgroundTopColor;
	Color get backgroundBottomColor;
	Color get backgroundOnboarding;
	Color get backgroundDrawer;
	Color get textButtonColor;
	Color get dividerDrawer;
	Color get colorIconNavbar;
	Color get textOutlineButtonColor;
	Color get notificationBackgroundColor;
	Color get labelColor;

	Color get yellow200;
	Color get tabSelectedColor;

	Color get onPrimaryColor {
		final Brightness brightness = ThemeData.estimateBrightnessForColor(primaryColor);

		return brightness == Brightness.dark ? Colors.white : Colors.black;
	}
	Color get primaryHighlightColor => Color.lerp(primaryColor, Colors.white, 0.35)!;

	InstallmentColors get installmentColors;

	Gradient? get onboardingGradient;
	Gradient? get vehicleHeaderGradient;

	double get borderRadius;

	Widget buildOnboardingPage(BuildContext context);

	List<Support> get supportList;

	bool get hasRememberMeToggle;
	bool get shouldAlwaysRememberLoginEmail;
}
