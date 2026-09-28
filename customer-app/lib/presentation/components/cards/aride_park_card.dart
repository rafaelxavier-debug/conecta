import 'package:aride/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/components/main/main_button.dart';

class ArideParkCard extends StatelessWidget {
	final String title, buttonTittle;
	final VoidCallback onTapButton;
	final Widget child;
	final AppConfig appConfig;

	const ArideParkCard({
		super.key,
		required this.title,
		required this.onTapButton,
		required this.child,
		required this.buttonTittle,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return Card(
			color: Colors.white,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(16)
			),
			elevation: 3,
			margin: const EdgeInsets.symmetric(
				horizontal: 16,
				vertical: 8
			),
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.all(16),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Text(
							title,
							textAlign: TextAlign.center,
							style: TextStyles.bodyMRegular.copyWith(
								fontWeight: FontWeight.w700,
								fontSize: 16,
								color: AppColors.black
							)
						),

						child,

						MainAppButton(
							label: buttonTittle,
							onPressed: onTapButton,
							textColor: appConfig.onPrimaryColor,
							borderRadius: appConfig.borderRadius,
							type: MainButtonType.large,
							backgroundColor: appConfig.primaryColor
						)
					]
				)
			)
		);
	}
}
