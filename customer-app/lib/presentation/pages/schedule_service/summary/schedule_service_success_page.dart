import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/marketplace_stripes.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSuccessPage extends StatelessWidget {
	const ScheduleServiceSuccessPage({super.key});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return PopScope(
			canPop: false,
			child: Scaffold(
				backgroundColor: AppColors.ink,
				body: Stack(
					children: [
						const Positioned(
							top: 0,
							right: 0,
							child: MarketplaceStripes(
								height: 160,
								opacity: 0.6
							)
						),

						const Positioned(
							bottom: 0,
							left: -40,
							child: MarketplaceStripes(
								height: 100,
								opacity: 0.25
							)
						),

						Center(
							child: Padding(
								padding: const EdgeInsets.symmetric(horizontal: 32),
								child: Column(
									mainAxisSize: MainAxisSize.min,
									children: [
										Container(
											width: 84,
											height: 84,
											decoration: const BoxDecoration(
												color: AppColors.yellow100,
												shape: BoxShape.circle
											),
											child: const Icon(
												Icons.check_rounded,
												size: 46,
												color: AppColors.black
											)
										),

										SpacerHeights.h24,

										Text(
											l10n.scheduleServiceSuccessTitle,
											style: TextStyles.display(),
											textAlign: TextAlign.center
										),

										SpacerHeights.h12,

										Text(
											l10n.scheduleServiceSuccessSubtitle,
											style: TextStyles.meta(
												color: AppColors.textGrey
											).copyWith(fontSize: 13),
											textAlign: TextAlign.center
										),

										SpacerHeights.h48,

										MainAppButton(
											label: l10n.scheduleServiceSuccessButtonHome,
											onPressed: () => context.pushAndRemoveUntilHome(),
											backgroundColor: AppColors.yellow100,
											textColor: AppColors.black,
											borderRadius: 24,
											type: MainButtonType.large
										)
									]
								)
							)
						)
					]
				)
			)
		);
	}
}
