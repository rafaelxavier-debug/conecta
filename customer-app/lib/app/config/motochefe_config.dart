import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/installment_colors.dart';

import 'package:aride/domain/enums/environment.dart';
import 'package:aride/domain/entities/support/support.dart';
import 'package:aride/domain/entities/support/support_contact.dart';

import 'package:aride/presentation/theme/motochefe_colors.dart';
import 'package:aride/presentation/theme/app_theme.dart';
import 'package:aride/presentation/pages/onboarding/motochefe/motochefe_onboarding_page.dart';
import 'package:aride/presentation/enums/support_type.dart';

class MotochefeConfig extends AppConfig {
	MotochefeConfig(super.environment);

	@override
	String get appName => 'MotoChefe Conecta';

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
	String get clientId => 'motochefe-app-customer';

	// Base URL da nossa API de oficina (deploy próprio, separado da api.aride.com.br).
	@override
	String get oficinaApiUrl {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
			case Environment.homolog:
				return 'https://api.motoos.com.br/';
		}
	}

	@override
	String get marketingApiUrl {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return 'https://api-marketing.aride.com.br/';

			case Environment.homolog:
				return 'https://api-hml-marketing.aride.com.br/';
		}
	}

	@override
	String get assetsPath => 'assets/motochefe';

	@override
	String get logoPath => '$assetsPath/logo_login.png';

	@override
	String get logoBlackPath => '$assetsPath/logo_black.png';

	@override
	String get manufacturerId => 'R8h7l';

	@override
	String get bussinessPartnerId {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return 'rw0Om';

			case Environment.homolog:
				return 'rw0Om';
		}
	}

	@override
	String get pagarMeAppId {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return 'pk_v2rGDzYHOhJRxpQ9';

			case Environment.homolog:
				return 'pk_test_J1Z4pPcDRhB34ld9';
		}
	}

	@override
	String get website => 'https://motochefe.aride.com.br/';

	@override
	List<Locale> get supportedLocales => const <Locale>[Locale('pt', 'BR')];

	@override
	List<String> get notificationTopics => ['motochefe_general'];

	@override
	Color get primaryColor => MotochefeColors.primary;

	@override
	Color get primaryColorLight => MotochefeColors.primary100;

	@override
	Color get primaryColorMedium => MotochefeColors.primary300;

	@override
	Color get primaryColorDark => MotochefeColors.primary800;

	@override
	Color get backgroundTopColor => MotochefeColors.backgroundTop;

	@override
	Color get backgroundBottomColor => MotochefeColors.backgroundBottom;

	@override
	Color get backgroundDrawer => MotochefeColors.backgroundDrawer;

	@override
	Color get backgroundOnboarding => MotochefeColors.backgroundOnboarding;

	@override
	Color get textButtonColor => MotochefeColors.textButton;

	@override
	Color get textOutlineButtonColor => MotochefeColors.textButton;

	@override
	Color get dividerDrawer => MotochefeColors.dividerDrawer;

	@override
	Color get colorIconNavbar => MotochefeColors.colorIconNavbar;

	@override
	Color get yellow200 => MotochefeColors.yellow200;

	@override
	Color get tabSelectedColor => MotochefeColors.tabSelected;

	@override
  	Color get notificationBackgroundColor => MotochefeColors.primary;

	@override
  	Color get labelColor => Colors.white;

	@override
	InstallmentColors get installmentColors => const InstallmentColors(
		paid: MotochefeColors.installmentPaid,
		paidBackground: MotochefeColors.installmentPaidBackground,
		paidBorder: MotochefeColors.installmentPaidBorderColor,
		pending: MotochefeColors.installmentPending,
		pendingBackground: MotochefeColors.installmentPendingBackground,
		pendingBorder: MotochefeColors.installmentPendingBorderColor,
		overdue: MotochefeColors.installmentOverdue,
		overdueBackground: MotochefeColors.installmentOverdueBackground,
		overdueBorder: MotochefeColors.installmentOverdueBorderColor
	);

	@override
	Gradient? get onboardingGradient => MotochefeColors.onboardingGradient;

	@override
	Gradient? get vehicleHeaderGradient => MotochefeColors.vehicleHeaderGradient;

	@override
	ThemeData get theme => AppTheme.build();

	@override
	double get borderRadius => 24;

	@override
	Widget buildOnboardingPage(BuildContext context) => MotochefeOnboardingPage();

	@override
	List<Support> get supportList => [
		Support(
			title: 'Central de atendimento ao cliente Sura',
			subtitle: 'segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.phone,
					value: '0800 728 2116'
				)
			]
		),
		Support(
			title: 'Atendimento MotoChefe Conecta',
			subtitle: 'segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.phone,
					value: '0800 799 9941'
				),
				SupportContact(
					type: SupportType.whatsapp,
					value: '+5521966362661'
				),
				SupportContact(
					type: SupportType.email,
					value: 'contato@motochefeconecta.com.br'
				)
			]
		),
		Support(
			title: 'Atendimento ao público SUSEP',
			subtitle: 'segunda a sexta: 9h às 18h',
			supportContactList: [
				SupportContact(
					type: SupportType.phone,
					value: '0800 021 8484'
				)
			]
		)
	];

	@override
	bool get hasRememberMeToggle => false;

	@override
	bool get shouldAlwaysRememberLoginEmail => true;
}
