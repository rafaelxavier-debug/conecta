import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_extensions.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceWeekDayCell extends StatelessWidget {
	final int day;
	final AppLocalizations l10n;

	const ScheduleServiceWeekDayCell({
		super.key,
		required this.day,
		required this.l10n
	});

	@override
	Widget build(BuildContext context) {
		return Center(
			child: Text(
				ScheduleServiceCalendarLabels.weekDayName(l10n, day),
				style: TextStyles.bodySmall(color: AppColors.black)
			)
		);
	}
}
