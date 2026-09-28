import 'package:calendar_view/calendar_view.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_header.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_day_cell.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_week_day_cell.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceCalendarWidget extends StatefulWidget {
    final DateTime selectedDate;
    final void Function(DateTime) onDateSelected;
    final AppConfig appConfig;
    final AppLocalizations l10n;

    const ScheduleServiceCalendarWidget({
        super.key,
        required this.selectedDate,
        required this.onDateSelected,
        required this.appConfig,
        required this.l10n,
    });

    @override
    State<ScheduleServiceCalendarWidget> createState() =>
        _ScheduleServiceCalendarWidgetState();
}

class _ScheduleServiceCalendarWidgetState
    extends State<ScheduleServiceCalendarWidget> {
    final GlobalKey<MonthViewState> _monthKey = GlobalKey<MonthViewState>();

    void _previousMonth() => _monthKey.currentState?.previousPage();

    void _nextMonth() => _monthKey.currentState?.nextPage();

    bool _isSameDay(DateTime a, DateTime b) =>
        a.year == b.year && a.month == b.month && a.day == b.day;

    @override
    Widget build(BuildContext context) {
        return Container(
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                    BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                    ),
                ],
            ),
            child: CalendarControllerProvider(
                controller: EventController(),
                child: SizedBox(
                    height: 240,
                    child: MonthView(
                        key: _monthKey,
                        width: double.infinity,
                        cellAspectRatio: 1.5,
                        showBorder: false,
                        initialMonth: widget.selectedDate,
                        minMonth: DateTime.now(),
                        maxMonth: DateTime.now().add(const Duration(days: 365)),
                        startDay: WeekDays.monday,
                        headerBuilder: (date) => ScheduleServiceCalendarHeader(
                            date: date,
                            primaryColor: AppColors.primary,
                            l10n: widget.l10n,
                            onPrevious: _previousMonth,
                            onNext: _nextMonth,
                        ),
                        weekDayBuilder: (day) => ScheduleServiceWeekDayCell(
                            day: day,
                            l10n: widget.l10n,
                        ),
                        cellBuilder: (date, events, isToday, isInMonth, hideDaysNotInMonth) {
                            final bool isPast = date.isBefore(
                                DateTime.now().subtract(const Duration(days: 1)),
                            );

                            return ScheduleServiceDayCell(
                                date: date,
                                isToday: isToday,
                                isInMonth: isInMonth,
                                isSelected: _isSameDay(date, widget.selectedDate),
                                isPast: isPast,
                                primaryColor: AppColors.primary,
                                onTap: isPast ? null : () => widget.onDateSelected(date),
                            );
                        },
                    ),
                ),
            ),
        );
    }
}
