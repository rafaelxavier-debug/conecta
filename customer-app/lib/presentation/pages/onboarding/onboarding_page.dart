import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/app/config/app_config.dart';

class OnboardingPage extends StatefulWidget {
	const OnboardingPage({ super.key });

	@override
	State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return appConfig.buildOnboardingPage(context);
	}
}
