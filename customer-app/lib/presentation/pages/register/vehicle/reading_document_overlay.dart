import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class ReadingDocumentOverlay extends StatelessWidget {
	final AppConfig appConfig;

	const ReadingDocumentOverlay({
		super.key,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Scaffold(
			appBar: MainAppBar(
				title: AppLocalizations.of(context)!.registerVehicleTitle,
				showBackButton: false,
				showNotifications: false
			),
			body: Center(
				child: Column(
					mainAxisSize: MainAxisSize.min,
					children: [
						CircularProgressIndicator(
							color: appConfig.primaryColor
						),
						
						SpacerHeights.h16,

						Text(
							l10n.registerVehicleLoadingDoc,
							style: Theme.of(context).textTheme.bodyMedium
						)
					]
				)
			)
		);
	}
}
