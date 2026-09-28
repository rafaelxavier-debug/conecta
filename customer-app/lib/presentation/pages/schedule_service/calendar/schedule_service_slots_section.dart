import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_slots_grid.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSlotsSection extends StatelessWidget {
	final AppState<List<AvailableSlot>> state;
	final AvailableSlot? selected;
	final void Function(AvailableSlot) onSelect;
	final DateTime selectedDate;
	final AppConfig appConfig;
	final AppLocalizations l10n;

	const ScheduleServiceSlotsSection({
		super.key,
		required this.state,
		required this.selected,
		required this.onSelect,
		required this.selectedDate,
		required this.appConfig,
		required this.l10n
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(
					l10n.scheduleServiceCalendarAvailableSlots.toUpperCase(),
					style: TextStyles.eyebrow()
				),

				SpacerHeights.h12,

				if (state.isLoading)
					const Center(child: CircularProgressIndicator())
				else if (state.isSuccess)
					ScheduleServiceSlotsGrid(
						slots: state.data!,
						selected: selected,
						onSelect: onSelect,
						selectedDate: selectedDate,
						appConfig: appConfig
					)
				else if (state.isEmpty)
					Text(
						l10n.scheduleServiceCalendarNoSlots,
						style: TextStyles.bodySmall(
							color: AppColors.textGrey
						)
					)
			]
		);
	}
}
