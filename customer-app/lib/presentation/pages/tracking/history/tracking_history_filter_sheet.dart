import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/enums/tracking_history_preset.dart';
import 'package:aride/presentation/theme/app_colors.dart';

Future<TrackingHistoryPreset?> showTrackingHistoryFilterSheet({
	required BuildContext context,
	required TrackingHistoryPreset activePreset,
	required Color primaryColor,
	required double borderRadius
}) {
	return showModalBottomSheet<TrackingHistoryPreset>(
		context: context,
		isScrollControlled: true,
		backgroundColor: AppColors.transparent,
		builder: (_) => _TrackingHistoryFilterSheet(
			activePreset: activePreset,
			primaryColor: primaryColor,
			borderRadius: borderRadius
		)
	);
}

class _TrackingHistoryFilterSheet extends StatefulWidget {
	final TrackingHistoryPreset activePreset;
	final Color primaryColor;
	final double borderRadius;

	const _TrackingHistoryFilterSheet({
		required this.activePreset,
		required this.primaryColor,
		required this.borderRadius
	});

	@override
	State<_TrackingHistoryFilterSheet> createState() => _TrackingHistoryFilterSheetState();
}

class _TrackingHistoryFilterSheetState extends State<_TrackingHistoryFilterSheet> {
	late TrackingHistoryPreset _selectedPreset;

	@override
	void initState() {
		super.initState();
		_selectedPreset = widget.activePreset;
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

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

							SpacerHeights.h16,

							_buildOption(l10n.trackingHistoryToday, TrackingHistoryPreset.today),
							_buildOption(l10n.trackingHistoryLastThreeDays, TrackingHistoryPreset.lastThreeDays),
							_buildOption(l10n.trackingHistoryPreviousWeek, TrackingHistoryPreset.previousWeek),
							_buildOption(l10n.trackingHistoryPreviousMonth, TrackingHistoryPreset.previousMonth),

							_buildCustomOption(l10n.trackingHistorySelectDate),

							SpacerHeights.h16,

							MainAppButton(
								label: l10n.trackingHistoryApply,
								onPressed: () => Navigator.of(context).pop(_selectedPreset),
								textColor: AppColors.textDark,
								backgroundColor: widget.primaryColor,
								borderRadius: widget.borderRadius,
								type: MainButtonType.none
							),

							SpacerHeights.h16,

							MainAppButton(
								label: l10n.trackingHistoryCancel,
								onPressed: () => Navigator.of(context).pop(),
								textColor: AppColors.textDark,
								borderColor: widget.primaryColor,
								borderRadius: widget.borderRadius,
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

	Widget _buildOption(String label, TrackingHistoryPreset preset) {
		return InkWell(
			onTap: () => setState(() => _selectedPreset = preset),
			child: Container(
				height: 40,
				padding: const EdgeInsets.only(left: 24),
				decoration: const BoxDecoration(
					border: Border(
						bottom: BorderSide(
							color: AppColors.trackingMapControlBorder
						)
					)
				),
				child: Row(
					children: [
						Expanded(child: Text(label, style: TextStyles.caption)),

						Radio<TrackingHistoryPreset>(
							value: preset,
							groupValue: _selectedPreset,
							onChanged: (value) {
								if (value == null) return;

								setState(() => _selectedPreset = value);
							},
							activeColor: widget.primaryColor
						)
					]
				)
			)
		);
	}

	Widget _buildCustomOption(String label) {
		return InkWell(
			onTap: () => Navigator.of(context).pop(TrackingHistoryPreset.custom),
			child: Container(
				height: 40,
				padding: const EdgeInsets.only(left: 24, right: 10),
				child: Row(
					children: [
						Expanded(
							child: Text(
								label,
								style: TextStyles.caption
							)
						),

						const Icon(
							Icons.chevron_right,
							size: 24
						)
					]
				)
			)
		);
	}
}
