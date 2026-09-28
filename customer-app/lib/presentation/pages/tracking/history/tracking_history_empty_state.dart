import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class TrackingHistoryEmptyState extends StatelessWidget {
	final String description;

	const TrackingHistoryEmptyState({
		super.key,
		required this.description
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.only(top: 28),
			child: Column(
				children: [
					const Icon(
						Icons.location_off_outlined,
						size: 28,
						color: AppColors.border
					),

					SpacerHeights.h20,

					Text(
						AppLocalizations.of(context)!.trackingHistoryEmptyTitle,
						textAlign: TextAlign.center,
						style: TextStyles.title(
							color: AppColors.textDark
						)
					),

					SpacerHeights.h12,

					Text(
						description,
						textAlign: TextAlign.center,
						style: TextStyles.caption.copyWith(
							fontWeight: FontWeight.w400
						)
					)
				]
			),
		);
	}
}
