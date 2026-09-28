import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/l10n/app_localizations.dart';

extension ScheduleServiceDateExtension on DateTime {
	String scheduleFullDate(AppLocalizations l10n) {
		final List<String> weekDays = [
			l10n.scheduleServiceSummaryWeekMonday,
			l10n.scheduleServiceSummaryWeekTuesday,
			l10n.scheduleServiceSummaryWeekWednesday,
			l10n.scheduleServiceSummaryWeekThursday,
			l10n.scheduleServiceSummaryWeekFriday,
			l10n.scheduleServiceSummaryWeekSaturday,
			l10n.scheduleServiceSummaryWeekSunday
		];

		final List<String> months = [
			l10n.scheduleServiceSummaryMonthJanuary,
			l10n.scheduleServiceSummaryMonthFebruary,
			l10n.scheduleServiceSummaryMonthMarch,
			l10n.scheduleServiceSummaryMonthApril,
			l10n.scheduleServiceSummaryMonthMay,
			l10n.scheduleServiceSummaryMonthJune,
			l10n.scheduleServiceSummaryMonthJuly,
			l10n.scheduleServiceSummaryMonthAugust,
			l10n.scheduleServiceSummaryMonthSeptember,
			l10n.scheduleServiceSummaryMonthOctober,
			l10n.scheduleServiceSummaryMonthNovember,
			l10n.scheduleServiceSummaryMonthDecember
		];

		final String weekDayName = weekDays[weekday - 1];
		final String monthName = months[month - 1];

		return '$weekDayName, $day de $monthName de $year';
	}
}

extension ScheduleServiceSlotExtension on AvailableSlot {
	bool isPast(DateTime selectedDate) {
		final DateTime now = DateTime.now();
		final bool isToday =
			selectedDate.year == now.year &&
			selectedDate.month == now.month &&
			selectedDate.day == now.day;
		if (!isToday) return false;

		final List<String> parts = time.split(':');
		if (parts.length < 2) return false;

		final DateTime slotTime = DateTime(
			now.year,
			now.month,
			now.day,
			int.tryParse(parts.first) ?? 0,
			int.tryParse(parts[1]) ?? 0
		);

		return slotTime.isBefore(now);
	}
}

abstract class ScheduleServiceCalendarLabels {
	static String weekDayName(AppLocalizations l10n, int index) {
		final List<String> days = [
			l10n.calendarWeekDayMon,
			l10n.calendarWeekDayTue,
			l10n.calendarWeekDayWed,
			l10n.calendarWeekDayThu,
			l10n.calendarWeekDayFri,
			l10n.calendarWeekDaySat,
			l10n.calendarWeekDaySun
		];

		return days[index % 7];
	}
}
