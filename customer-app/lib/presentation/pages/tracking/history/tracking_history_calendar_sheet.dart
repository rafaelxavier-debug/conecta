import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/models/tracking_history_date_range.dart';
import 'package:aride/presentation/models/tracking_history_sheet_style.dart';
import 'package:aride/presentation/theme/app_colors.dart';

Future<TrackingHistoryDateRange?> showTrackingHistoryCalendarSheet({
	required BuildContext context,
	required TrackingHistoryDateRange activeRange,
	required TrackingHistorySheetStyle style,
	required DateTime lastDate
}) {
	return showModalBottomSheet<TrackingHistoryDateRange>(
		context: context,
		isScrollControlled: true,
		backgroundColor: AppColors.transparent,
		builder: (_) => _TrackingHistoryCalendarSheet(
			activeRange: activeRange,
			style: style,
			lastDate: lastDate
		)
	);
}

class _TrackingHistoryCalendarSheet extends StatefulWidget {
	final TrackingHistoryDateRange activeRange;
	final TrackingHistorySheetStyle style;
	final DateTime lastDate;

	const _TrackingHistoryCalendarSheet({
		required this.activeRange,
		required this.style,
		required this.lastDate
	});

	@override
	State<_TrackingHistoryCalendarSheet> createState() => _TrackingHistoryCalendarSheetState();
}

class _TrackingHistoryCalendarSheetState extends State<_TrackingHistoryCalendarSheet> {
	late DateTime _visibleMonth, _startDate;

	DateTime? _endDate;
	bool _isSelectingMonth = false;

	@override
	void initState() {
		super.initState();

		_startDate = _dateOnly(widget.activeRange.start);
		_endDate = _dateOnly(widget.activeRange.end);
		_visibleMonth = DateTime(_startDate.year, _startDate.month);
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final MaterialLocalizations materialL10n = MaterialLocalizations.of(context);

		return SafeArea(
			top: false,
			child: Material(
				color: AppColors.white,
				borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
				child: Padding(
					padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
					child: Column(
						mainAxisSize: MainAxisSize.min,
						children: [
							_buildHandle(),

							SpacerHeights.h24,

							_buildMonthHeader(materialL10n),

							SpacerHeights.h20,

							if (_isSelectingMonth)
								_buildMonthSelector()
							else ...[
								_buildWeekHeader(materialL10n),
								SpacerHeights.h8,
								_buildDays()
							],

							SpacerHeights.h24,

							MainAppButton(
								label: l10n.trackingHistoryApply,
								onPressed: _apply,
								textColor: AppColors.textDark,
								backgroundColor: widget.style.primaryColor,
								borderRadius: widget.style.borderRadius,
								type: MainButtonType.none
							),

							SpacerHeights.h16,

							MainAppButton(
								label: l10n.trackingHistoryCancel,
								onPressed: () => Navigator.of(context).pop(),
								textColor: AppColors.textDark,
								borderColor: widget.style.primaryColor,
								borderRadius: widget.style.borderRadius,
								type: MainButtonType.none
							)
						]
					)
				)
			)
		);
	}

	Widget _buildHandle() {
		return Container(
			width: 77,
			height: 3,
			decoration: BoxDecoration(
				color: AppColors.trackingMapControlBorder,
				borderRadius: BorderRadius.circular(2)
			)
		);
	}

	Widget _buildMonthHeader(MaterialLocalizations l10n) {
		final DateTime lastSelectableDate = _lastSelectableDate;
		final bool canGoNext = _isSelectingMonth ? 
			_visibleMonth.year < lastSelectableDate.year : 
			!DateTime(_visibleMonth.year, _visibleMonth.month + 1).isAfter(
				DateTime(lastSelectableDate.year, lastSelectableDate.month)
			);

		return Row(
			children: [
				Expanded(
					child: InkWell(
						onTap: () {
							setState(() => _isSelectingMonth = !_isSelectingMonth);
						},
						borderRadius: BorderRadius.circular(8),
						child: Padding(
							padding: const EdgeInsets.symmetric(vertical: 8),
							child: Row(
								mainAxisSize: MainAxisSize.min,
								children: [
									Text(
										_isSelectingMonth
											? '${_visibleMonth.year}'
											: _visibleMonth.formatMonthYear(Localizations.localeOf(context).toString()),
										style: TextStyles.caption
									),

									SpacerWidths.w4,

									Icon(
										_isSelectingMonth ? Icons.arrow_drop_up : Icons.arrow_drop_down,
										size: 18
									)
								]
							)
						)
					)
				),

				IconButton(
					onPressed: () => _changeVisiblePeriod(-1),
					icon: const Icon(Icons.chevron_left),
					tooltip: l10n.previousMonthTooltip
				),

				IconButton(
					onPressed: canGoNext ? () => _changeVisiblePeriod(1) : null,
					icon: const Icon(Icons.chevron_right),
					tooltip: l10n.nextMonthTooltip
				)
			]
		);
	}

	void _changeVisiblePeriod(int delta) {
		setState(() {
			_visibleMonth = _isSelectingMonth ? 
				DateTime(_visibleMonth.year + delta, _visibleMonth.month) : 
				DateTime(_visibleMonth.year, _visibleMonth.month + delta);
		});
	}

	Widget _buildWeekHeader(MaterialLocalizations l10n) {
		return Row(
			children: l10n.narrowWeekdays.map((day) {
				return Expanded(
					child: Text(
						day.toUpperCase(),
						textAlign: TextAlign.center,
						style: TextStyles.bodyMRegular.copyWith(
							color: AppColors.textDark,
							fontSize: 16
						)
					)
				);
			}).toList()
		);
	}

	Widget _buildDays() {
		final int leadingDays = _visibleMonth.weekday % DateTime.daysPerWeek,
			daysInMonth = DateTime(_visibleMonth.year, _visibleMonth.month + 1, 0).day;

		return GridView.builder(
			shrinkWrap: true,
			physics: const NeverScrollableScrollPhysics(),
			gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
				crossAxisCount: 7,
				mainAxisExtent: 48
			),
			itemCount: ((leadingDays + daysInMonth + 6) ~/ 7) * 7,
			itemBuilder: (context, index) {
				final int day = index - leadingDays + 1;
				if (day < 1 || day > daysInMonth) return const Offstage();

				return _buildDay(DateTime(_visibleMonth.year, _visibleMonth.month, day));
			}
		);
	}

	Widget _buildDay(DateTime date) {
		final bool disabled = date.isAfter(_lastSelectableDate),
			isStart = _isSameDay(date, _startDate),
			isEnd = _endDate != null && _isSameDay(date, _endDate!),
			isInSelectedRange = _endDate != null &&
				!date.isBefore(_startDate) &&
				!date.isAfter(_endDate!);

		return InkWell(
			key: ValueKey<String>('tracking-history-day-${date.year}-${date.month}-${date.day}'),
			onTap: disabled ? null : () => _selectDate(date),
			child: Stack(
				fit: StackFit.expand,
				children: [
					if (isInSelectedRange && !(isStart && isEnd))
						Align(
							alignment: isStart
								? Alignment.centerRight
								: isEnd
								? Alignment.centerLeft
								: Alignment.center,
							child: FractionallySizedBox(
								widthFactor: isStart || isEnd ? 0.5 : 1,
								heightFactor: 1,
								child: ColoredBox(
									key: ValueKey<String>('tracking-history-range-${date.year}-${date.month}-${date.day}'),
									color: AppColors.trackingHistoryRange
								)
							)
						),

					Center(
						child: Container(
							key: ValueKey<String>('tracking-history-circle-${date.year}-${date.month}-${date.day}'),
							width: 40,
							height: 40,
							alignment: Alignment.center,
							decoration: BoxDecoration(
								color: isStart || isEnd ? widget.style.primaryColor : null,
								shape: BoxShape.circle
							),
							child: Text(
								'${date.day}',
								style: TextStyles.bodyMRegular.copyWith(
									color: disabled ? 
										AppColors.textGrey : 
										AppColors.textDark,
									fontSize: 16
								)
							)
						)
					)
				]
			)
		);
	}

	bool _isSameDay(DateTime first, DateTime second) {
		return first.year == second.year &&
			first.month == second.month &&
			first.day == second.day;
	}

	void _selectDate(DateTime date) {
		setState(() {
			if (_endDate != null) {
				_startDate = date;
				_endDate = null;
			} else if (date.isBefore(_startDate)) {
				_startDate = date;
			} else {
				_endDate = date;
			}
		});
	}

	Widget _buildMonthSelector() {
		final String locale = Localizations.localeOf(context).toString();

		return GridView.builder(
			shrinkWrap: true,
			physics: const NeverScrollableScrollPhysics(),
			gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
				crossAxisCount: 3,
				mainAxisExtent: 64,
				crossAxisSpacing: 8,
				mainAxisSpacing: 4
			),
			itemCount: DateTime.monthsPerYear,
			itemBuilder: (context, index) {
				final int month = index + 1;
				final DateTime date = DateTime(_visibleMonth.year, month);
				final bool disabled = date.isAfter(
					DateTime(_lastSelectableDate.year, _lastSelectableDate.month)
				);

				return InkWell(
					key: ValueKey<String>('tracking-history-month-${date.year}-$month'),
					onTap: disabled ? null : () => _selectMonth(month),
					borderRadius: BorderRadius.circular(24),
					child: Center(
						child: Container(
							padding: const EdgeInsets.symmetric(
								horizontal: 12,
								vertical: 8
							),
							decoration: BoxDecoration(
								color: month == _visibleMonth.month ? 
									widget.style.primaryColor : 
									null,
								borderRadius: BorderRadius.circular(24)
							),
							child: Text(
								DateFormat.MMMM(locale).format(date).capitalize(),
								style: TextStyles.caption.copyWith(
									color: disabled ? 
										AppColors.textGrey : 
										AppColors.textDark
								)
							)
						)
					)
				);
			}
		);
	}

	void _selectMonth(int month) {
		setState(() {
			_visibleMonth = DateTime(_visibleMonth.year, month);
			_isSelectingMonth = false;
		});
	}

	void _apply() {
		Navigator
			.of(context)
			.pop(
				TrackingHistoryDateRange(
					start: _startDate,
					end: _endDate ?? _startDate
				)
			);
	}

	DateTime get _lastSelectableDate {
		final DateTime lastDate = _dateOnly(widget.lastDate);
		if (_endDate != null) return lastDate;

		final DateTime maximumEndDate = TrackingHistoryDateRange.maximumEndDate(_startDate);

		return maximumEndDate.isBefore(lastDate) ? 
			maximumEndDate : 
			lastDate;
	}

	DateTime _dateOnly(DateTime date) {
		return DateTime(date.year, date.month, date.day);
	}
}
