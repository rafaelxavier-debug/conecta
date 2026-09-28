import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/di/injection.dart';

class AppColors {
	AppColors._();

	// Busca do flavor atual
	static AppConfig get _config => getIt<AppConfig>();

	// Cores dinâmicas do flavor
	static Color get primary => _config.primaryColor;
	static Color get primaryLight => _config.primaryColorLight;
	static Color get primaryMedium => _config.primaryColorMedium;
	static Color get primaryDark => _config.primaryColorDark;
	static Color get backgroundTop => _config.backgroundTopColor;
	static Color get backgroundBottom => _config.backgroundBottomColor;
	static Color get backgroundOnboarding => _config.backgroundOnboarding;
	static Color get backgroundDrawer => _config.backgroundDrawer;
	static Color get textButton => _config.textButtonColor;
	static Color get textOutlineButton => _config.textOutlineButtonColor;
	static Color get dividerDrawer => _config.dividerDrawer;
	static Color get colorIconNavbar => _config.colorIconNavbar;
	static Color get yellow200 => _config.yellow200;
	static Color get tabSelectedColor => _config.tabSelectedColor;
	static Color get notificationBackgroundColor => _config.notificationBackgroundColor;
	static Color get labelColor => _config.labelColor;

	static Gradient? get backgroundGradient => _config.onboardingGradient;

	// Cores compartilhadas (padrão)
	static const Color textDark = Color(0xFF333333);
	static const Color inputFill = Color(0xFFFFFFFF);
	static const Color inputBorder = Color(0xFFE1E1E1);
	static const Color border = Color(0xFFCCCCCC);
	static const Color darkBorder = Color(0xFF555555);
	static const Color navBarBorder = Color(0xFFE5E5E5);
	static const Color navBarIcon = Color(0xFF000000);
	static const Color navBarTitle = Color(0xFF121212);
	static const Color divider = Color(0xFFA3A3A3);
	static const Color white = Colors.white;
	static const Color black = Colors.black;
	static const Color background = Color(0xFFFBFBFB);
	static const Color transparent = Colors.transparent;
	static const Color notificationBadge = Color(0xFFEF4C4C);
	static const Color alertRed = Color(0xFFF45757);
	static const Color lightGrayFill = Color(0xFFF2F2F2);
	static const Color shadowColor = Color(0x40000000);
	static const Color grey150 = Color(0xFF727272);
	static const Color yellowCard = Color(0xFFFFF9C6);
	static const Color yellow100 = Color(0xFFF3C401);
	static const Color green = Color(0xFF90E151);
	static const Color textSecondary = Color(0xFF7C7C7C);
	static const Color footerColor = Color(0xFFE9ECEF);
	static const Color textGrey = Color(0xFFA3A3A3);
	static const Color infoBorder = Color(0xFFFFC400);
	static const Color alertGreen = Color(0xFF25A74B);
	static const Color greyCardPayment = Color(0xFF3D3D3D);
	static const Color brand = Color(0xFFF7CACA);
	static const Color goldSnackBar = Color(0xFFA88701);
	static const Color selectedCard = Color(0xFFFFF7D6);
	static const Color statusActive = Color(0xFF25A74B);
	static const Color header = Color(0xFF202020);
	static const Color termCard = Color(0xFFF9F9F9);
	static const Color trackingMapControlBorder = Color(0xFF8C8F97);
	static const Color trackingMapControlIcon = Color(0xDD000000);
	static const Color trackingContactOverlay = Color(0xA6000000);
	static const Color trackingBottomSheetShadow = Color(0x14000000);
	static const Color trackingHistoryRange = Color(0xFFFFF7C6);
	static const Color vehicleSummaryChipBorder = Color(0xFF8C8F97);
	static const Color vehicleSummaryShadow = Color(0xFFB7B9BE);
	static const Color vehicleSummaryIcon = Color(0xFF2D66D8);
	static const Color safeZoneWarning = Color(0xFFFCB34A);
	static const Color vehicleIconBackground = Color(0xFFD1A800);
	static const Color statusActiveBackground = Color(0xFFD4F7DC);
	static const Color ink = Color(0xFF0D0D0D);
	static const Color graphite = Color(0xFF202020);
	static const Color yellowTint = Color(0xFFFFFCE4);
	static const Color greenTint = Color(0xFFE7F5EC);
	static const Color shadowSoft = Color(0x14000000);
}
