import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/step_progress_bar.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class RegisterVehicleStepInfo extends StatelessWidget {
	final AppConfig appConfig;
	final VoidCallback onStart;

	const RegisterVehicleStepInfo({
		super.key,
		required this.appConfig,
		required this.onStart
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Column(
			children: [
				SpacerHeights.h24,

				const StepProgressBar(
					totalSteps: 6,
					completedSteps: 0
				),

				SpacerHeights.h24,

				Expanded(
					child: SingleChildScrollView(
						child: Column(
							children: [
								Image.asset(appConfig.logoBlackPath),

								SpacerHeights.h24,

								Text(
									l10n.registerVehicleDescription,
									textAlign: TextAlign.center,
									style: TextStyles.bodySmall(color: AppColors.black)
								),

								SpacerHeights.h32,

								Align(
									alignment: Alignment.centerLeft,
									child: Text(
										l10n.registerVehicleInfoWhatLabel,
										style: TextStyles.title(color: AppColors.black)
									)
								),

								SpacerHeights.h16,

								_buildInfoItemCard(
									icon: Icons.assignment_outlined,
									title: l10n.registerVehicleInfoItem1Title,
									description: l10n.registerVehicleInfoItem1Desc
								),

								SpacerHeights.h12,

								_buildInfoItemCard(
									icon: Icons.shield_outlined,
									title: l10n.registerVehicleInfoItem2Title,
									description: l10n.registerVehicleInfoItem2Desc
								)
							]
						)
					)
				),

				SpacerHeights.h16,

				MainAppButton(
					label: l10n.registerVehicleInfoButton,
					onPressed: onStart,
					textColor: appConfig.onPrimaryColor,
					borderRadius: appConfig.borderRadius,
					type: MainButtonType.large,
					backgroundColor: appConfig.primaryColor
				)
			]
		);
	}

	Widget _buildInfoItemCard({
		required IconData icon,
		required String title,
		required String description
	}) {
		return Container(
			padding: const EdgeInsets.all(8),
			decoration: BoxDecoration(
				border: Border.all(color: AppColors.border),
				borderRadius: BorderRadius.circular(12)
			),
			child: Row(
				children: [
					Container(
						width: 42,
						height: 42,
						decoration: BoxDecoration(
							border: Border.all(
								color: appConfig.primaryColor,
								width: 1.5
							),
							shape: BoxShape.circle,
						),
						child: Icon(
							icon,
							color: AppColors.black,
							size: 24
						)
					),

					SpacerWidths.w8,

					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									title,
									style: TextStyles.subtitle(color: AppColors.black)
								),

								Text(
									description,
									style: TextStyles.bodySmall(color: AppColors.black)
								)
							]
						)
					)
				]
			)
		);
	}
}
