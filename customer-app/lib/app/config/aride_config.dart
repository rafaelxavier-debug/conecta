import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/installment_colors.dart';

import 'package:aride/domain/enums/environment.dart';
import 'package:aride/domain/entities/support/support.dart';
import 'package:aride/domain/entities/support/support_contact.dart';

import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_page.dart';
import 'package:aride/presentation/theme/aride_colors.dart';
import 'package:aride/presentation/theme/app_theme.dart';
import 'package:aride/presentation/enums/support_type.dart';

class ArideConfig extends AppConfig {
	ArideConfig(super.environment);

	@override
	String get appName => 'Aride';

	@override
	String get realm {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return 'aride';

			case Environment.homolog:
				return 'aride_homol';
		}
	}

	@override
	String get clientId => 'aride-app-customer';

	// O flavor Aride não usa o módulo de oficina.
	@override
	String get oficinaApiUrl => '';

	// O flavor Aride não usa o módulo de marketing.
	@override
	String get marketingApiUrl => '';

	@override
	String get assetsPath => 'assets/aride';

	@override
	String get logoPath => '$assetsPath/logo_login.png';

	@override
	String get logoBlackPath => logoPath;

	@override
	String get manufacturerId => '';

	@override
	String get bussinessPartnerId => '';

	@override
	String get pagarMeAppId {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return 'pk_d4R8bw3CoRUVbAVw';

			case Environment.homolog:
				return 'pk_test_J1Z4pPcDRhB34ld9';
		}
	}
	
	@override
	String get website => 'https://www.aride.com.br';

	@override
	List<Locale> get supportedLocales => const <Locale>[Locale('pt', 'BR')];

	@override
	List<String> get notificationTopics => ['aride_general', 'aride_promotions'];

	@override
	Color get primaryColor => ArideColors.primary;

	@override
	Color get primaryColorLight => ArideColors.primary100;

	@override
	Color get primaryColorMedium => ArideColors.primary300;

	@override
	Color get primaryColorDark => ArideColors.primary800;

	@override
	Color get backgroundTopColor => ArideColors.backgroundTop;

	@override
	Color get backgroundBottomColor => ArideColors.backgroundBottom;

	@override
	Color get backgroundDrawer => ArideColors.backgroundDrawer;

	@override
	Color get backgroundOnboarding => ArideColors.backgroundOnboarding;

	@override
	Color get textButtonColor => ArideColors.textButton;

	@override
	Color get textOutlineButtonColor => ArideColors.primary;

	@override
	Color get dividerDrawer => ArideColors.dividerDrawer;

	@override
	Color get colorIconNavbar => ArideColors.colorIconNavbar;

	@override
	Color get yellow200 => ArideColors.primary;

	@override
	Color get tabSelectedColor => ArideColors.tabSelected;

	@override
  	Color get notificationBackgroundColor => ArideColors.notificationBackgroundColor;

	@override
  	Color get labelColor => Colors.black;

	@override
	InstallmentColors get installmentColors => const InstallmentColors(
		paid: Colors.green,
		paidBackground: Color(0xFFE8F5E9),
		paidBorder: Colors.green,
		pending: Colors.orange,
		pendingBackground: Color(0xFFFFF3E0),
		pendingBorder: Colors.orange,
		overdue: Colors.red,
		overdueBackground: Color(0xFFFFEBEE),
		overdueBorder: Colors.red
	);

	@override
	Gradient? get onboardingGradient => null;

	@override
	Gradient? get vehicleHeaderGradient => null;

	@override
	ThemeData get theme => AppTheme.build();

	@override
	double get borderRadius => 8;

	@override
	Widget buildOnboardingPage(BuildContext context) => ArideOnboardingPage();

	@override
	List<Support> get supportList => [
		Support(
			title: 'Ligar para Aride',
			subtitle: 'Segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.phone,
					value: '0800 710 0503'
				)
			]
		),
		Support(
			title: 'Whatsapp Aride',
			subtitle: 'Segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.whatsapp,
					value: '552130823590'
				)
			]
		),
		Support(
			title: 'E-mail Aride',
			subtitle: 'Segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.email,
					value: 'contato@aride.com.br'
				)
			]
		),
		Support(
			title: 'Atendimento ao público SUSEP',
			subtitle: 'Segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.phone,
					value: '0800 021 8484'
				)
			]
		)
	];

	@override
	bool get hasRememberMeToggle => true;

	@override
	bool get shouldAlwaysRememberLoginEmail => false;
}
