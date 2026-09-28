import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_slot_chip.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_extensions.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSlotsGrid extends StatelessWidget {
	final List<AvailableSlot> slots;
	final AvailableSlot? selected;
	final void Function(AvailableSlot) onSelect;
	final DateTime selectedDate;
	final AppConfig appConfig;

	const ScheduleServiceSlotsGrid({
		super.key,
		required this.slots,
		required this.selected,
		required this.onSelect,
		required this.selectedDate,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return Wrap(
			spacing: 10,
			runSpacing: 8,
			children: slots.map((slot) {
				final bool isSelected = selected?.time == slot.time,
					isPast = slot.isPast(selectedDate);

				return ScheduleServiceSlotChip(
					slot: slot,
					isSelected: isSelected,
					isPast: isPast,
					primaryColor: AppColors.primary,
					onTap: isPast || !slot.available ? null : () => onSelect(slot)
				);
			}).toList()
		);
	}
}
