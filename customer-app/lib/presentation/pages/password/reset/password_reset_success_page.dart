import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/app_text_styles.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';

class PasswordResetSuccessPage extends StatefulWidget {
	const PasswordResetSuccessPage({ super.key });

	@override
	State<PasswordResetSuccessPage> createState() => _PasswordResetSuccessPageState();
}

class _PasswordResetSuccessPageState extends State<PasswordResetSuccessPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Container(
				decoration: appConfig.getBackgroundDecoration(),
				child: SafeArea(
					child: Center(
						child: Padding(
							padding: const EdgeInsets.symmetric(horizontal: 24),
							child: ConstrainedBox(
								constraints: const BoxConstraints(maxWidth: 400),
								child: Column(
									mainAxisSize: MainAxisSize.min,
									children: [
										Container(
											width: 64,
											height: 64,
											decoration: BoxDecoration(
												shape: BoxShape.circle,
												border: Border.all(
													color: Colors.white,
													width: 4
												)
											),
											child: Icon(
												Icons.check,
												size: 32,
												color: Colors.white
											)
										),

										SpacerHeights.h32,

										Text(
											AppLocalizations.of(context)!.passwordResetSuccessTitle,
											style: AppTextStyles.pageTitle,
											textAlign: TextAlign.center
										),

										SpacerHeights.h40,

										MainAppButton(
											label: AppLocalizations.of(context)!.returnToLogin,
											onPressed: () => context.pushLogin(),
											textColor: AppColors.textButton,
											borderRadius: 26,
											type: MainButtonType.large,
											backgroundColor: Theme.of(context).colorScheme.primary
										)
									]
								)
							)
						)
					)
				)
			)
		);
	}
}
