class TrackingHistoryDateRange {
	final DateTime start, end;

	const TrackingHistoryDateRange({required this.start, required this.end});

	static DateTime maximumEndDate(DateTime start) {
		final DateTime nextMonth = DateTime(start.year, start.month + 1);
		final int lastDayOfNextMonth = DateTime(start.year, start.month + 2, 0).day,
			endDay = start.day > lastDayOfNextMonth ?
				lastDayOfNextMonth :
				start.day;

		return DateTime(nextMonth.year, nextMonth.month, endDay);
	}
}
