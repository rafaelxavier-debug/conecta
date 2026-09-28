import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSummaryInfoNote extends StatelessWidget {
	const ScheduleServiceSummaryInfoNote({super.key});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Container(
			padding: const EdgeInsets.all(14),
			decoration: BoxDecoration(
				color: AppColors.yellowTint,
				borderRadius: BorderRadius.circular(14),
				border: Border.all(color: AppColors.yellow100, width: 1)
			),
			child: Row(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					const Icon(
						Icons.info_outline,
						size: 16,
						color: AppColors.black
					),

					SpacerWidths.w10,

					Expanded(
						child: Text(
							l10n.scheduleServiceSummaryNoteText,
							style: TextStyles.meta(
								color: AppColors.black
							)
						)
					)
				]
			)
		);
	}
}
