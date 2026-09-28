import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/motochefe_config.dart';

class ConfigBasedLayout extends StatelessWidget {
	final AppConfig appConfig;

	final Widget aride;
	final Widget motochefe;

	const ConfigBasedLayout({
		super.key,
		required this.appConfig,
		required this.aride,
		required this.motochefe
	});

	@override
	Widget build(BuildContext context) {
		if (appConfig is MotochefeConfig) {
			return motochefe;
		}

		return aride;
	}
}
