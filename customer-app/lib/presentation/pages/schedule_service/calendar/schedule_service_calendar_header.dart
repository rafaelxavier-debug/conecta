import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceCalendarHeader extends StatelessWidget {
    final DateTime date;
    final Color primaryColor;
    final AppLocalizations l10n;
    final VoidCallback onPrevious;
    final VoidCallback onNext;

    const ScheduleServiceCalendarHeader({
        super.key,
        required this.date,
        required this.primaryColor,
        required this.l10n,
        required this.onPrevious,
        required this.onNext,
    });

    String _monthName() {
        final months = [
            l10n.calendarMonthJanuary,
            l10n.calendarMonthFebruary,
            l10n.calendarMonthMarch,
            l10n.calendarMonthApril,
            l10n.calendarMonthMay,
            l10n.calendarMonthJune,
            l10n.calendarMonthJuly,
            l10n.calendarMonthAugust,
            l10n.calendarMonthSeptember,
            l10n.calendarMonthOctober,
            l10n.calendarMonthNovember,
            l10n.calendarMonthDecember,
        ];

        return months[date.month - 1];
    }

    Widget _navButton(IconData icon, VoidCallback onTap) {
        return InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                    color: AppColors.lightGrayFill,
                    shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: AppColors.black),
            ),
        );
    }

    @override
    Widget build(BuildContext context) {
        return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    _navButton(Icons.chevron_left, onPrevious),

                    Text(
                        '${_monthName()} ${date.year}',
                        style: TextStyles.cardHeading(),
                    ),

                    _navButton(Icons.chevron_right, onNext),
                ],
            ),
        );
    }
}
