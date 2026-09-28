import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/custom_divider.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class NavigationDialog extends StatelessWidget {
	final String address;

	const NavigationDialog({
		super.key,
		required this.address
	});

	Future<void> _openGoogleMaps(BuildContext context) async {
		final uri = Uri.parse(
			'https://www.google.com/maps/dir/?api=1&destination=$address',
		);
		await _launchURL(context, uri);
	}

	Future<void> _openWaze(BuildContext context) async {
		final uri = Uri.parse(
			'https://waze.com/ul?q=$address&navigate=yes',
		);
		await _launchURL(context, uri);
	}

	Future<void> _openAppleMaps(BuildContext context) async {
		final uri = Uri.parse('https://maps.apple.com/?q=$address');
		await _launchURL(context, uri);
	}

	Future<void> _launchURL(BuildContext context, Uri uri) async {
		if (await canLaunchUrl(uri)) {
			await launchUrl(uri, mode: LaunchMode.externalApplication);
			if (context.mounted) {
				Navigator.of(context).pop();
			}
		} else {
			debugPrint('Could not open map for location: $uri');
		}
	}

	@override
	Widget build(BuildContext context) {
		return Dialog(
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(16.0)
			),
			elevation: 0,
			backgroundColor: Colors.white,
			child: Column(
				mainAxisSize: MainAxisSize.min,
				crossAxisAlignment: CrossAxisAlignment.stretch,
				children: <Widget>[
					Container(
						padding: const EdgeInsets.only(
							top: 24,
							right: 24,
							bottom: 16
						),
						child: 
							Align(
								alignment: Alignment.topRight,
								child: InkWell(
									onTap: () => Navigator.of(context).pop(),
									child: const Icon(
										Icons.close,
										color: Colors.black
									)
								)
							)
					),

					CustomDivider(),

					Container(
						padding: const EdgeInsets.all(24.0),
						child: Column(
							children: [
								Text(
									AppLocalizations.of(context)!.navigationDialogChooseApp,
									textAlign: TextAlign.center,
									style: TextStyles.body(
										fontSize: 18,
										color: AppColors.textDark
									)
								),

								SpacerHeights.h24,

								MainAppButton(
									label: AppLocalizations.of(context)!.navigationDialogOpenGoogleMaps,
									onPressed: () => _openGoogleMaps(context),
									type: MainButtonType.large,
									backgroundColor: AppColors.primary,
									textColor: Colors.black,
									borderRadius: 30.0,
									fontWeight: FontWeight.bold
								),

								SpacerHeights.h16,

								MainAppButton(
									label: AppLocalizations.of(context)!.navigationDialogOpenWaze,
									onPressed: () => _openWaze(context),
									type: MainButtonType.large,
									backgroundColor: Colors.white,
									textColor: Colors.black,
									borderRadius: 30.0,
									borderColor: AppColors.primary,
									fontWeight: FontWeight.bold
								),

								if (Platform.isIOS) ... [
									SpacerHeights.h16,
									MainAppButton(
										label: AppLocalizations.of(context)!.navigationDialogOpenAppleMaps,
										onPressed: () => _openAppleMaps(context),
										type: MainButtonType.large,
										backgroundColor: Colors.white,
										textColor: Colors.black,
										borderRadius: 30.0,
										borderColor: AppColors.primary,
										fontWeight: FontWeight.bold
									)
								]
							]
						),
					)
				]
			)
		);
	}
}
