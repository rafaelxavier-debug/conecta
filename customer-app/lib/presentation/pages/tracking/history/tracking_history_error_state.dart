import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class TrackingHistoryErrorState extends StatelessWidget {
	final Color primaryColor;
	final VoidCallback onRetry;

	const TrackingHistoryErrorState({
		super.key,
		required this.primaryColor,
		required this.onRetry
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Padding(
			padding: const EdgeInsets.only(top: 28),
			child: Column(
				children: [
					const Icon(
						Icons.warning_amber_outlined,
						size: 28,
						color: AppColors.alertRed
					),

					SpacerHeights.h20,

					Text(
						l10n.trackingHistoryErrorTitle,
						textAlign: TextAlign.center,
						style: TextStyles.title(
							color: AppColors.textDark
						)
					),

					SpacerHeights.h12,

					Text(
						l10n.trackingHistoryErrorDescription,
						textAlign: TextAlign.center,
						style: TextStyles.caption.copyWith(
							fontWeight: FontWeight.w400
						)
					),

					SpacerHeights.h20,

					MainAppButton(
						label: l10n.trackingRetryButton,
						onPressed: onRetry,
						textColor: AppColors.textDark,
						borderRadius: 24,
						type: MainButtonType.none,
						backgroundColor: AppColors.white,
						borderColor: primaryColor
					)
				]
			)
		);
	}
}
