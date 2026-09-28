import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/tracking/history_position_item.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class TrackingHistoryPositionCard extends StatefulWidget {
	final HistoryPositionItem position;
	final String date;
	final Color primaryColor;
	final bool selected;
	final String? resolvedAddress;
	final ValueChanged<HistoryPositionItem>? onAddressNeeded;
	final Future<void> Function(BuildContext, HistoryPositionItem)? onPressed;

	const TrackingHistoryPositionCard({
		super.key,
		required this.position,
		required this.date,
		required this.primaryColor,
		required this.selected,
		required this.resolvedAddress,
		required this.onAddressNeeded,
		required this.onPressed
	});

	@override
	State<TrackingHistoryPositionCard> createState() => _TrackingHistoryPositionCardState();
}

class _TrackingHistoryPositionCardState extends State<TrackingHistoryPositionCard> {
	bool _didRequestAddress = false;

	@override
	void initState() {
		super.initState();
		_requestAddressIfNeeded();
	}

	@override
	void didUpdateWidget(covariant TrackingHistoryPositionCard oldWidget) {
		super.didUpdateWidget(oldWidget);

		if (oldWidget.position.id != widget.position.id) {
			_didRequestAddress = false;
		}

		_requestAddressIfNeeded();
	}

	void _requestAddressIfNeeded() {
		if (_didRequestAddress ||
			widget.onAddressNeeded == null ||
			widget.position.address.trim().isNotEmpty ||
			widget.resolvedAddress?.trim().isNotEmpty == true
		) {
			return;
		}

		_didRequestAddress = true;

		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!mounted) return;

			widget.onAddressNeeded!(widget.position);
		});
	}

	String _resolveAddress(BuildContext context) {
		final String originalAddress = widget.position.address.trim();
		if (originalAddress.isNotEmpty) return originalAddress;

		final String resolvedAddress = widget.resolvedAddress?.trim() ?? '';
		if (resolvedAddress.isNotEmpty) return resolvedAddress;

		return AppLocalizations.of(context)!.trackingHistoryAddressLoading;
	}

	@override
	Widget build(BuildContext context) {
		final HistoryPositionItem position = widget.position;
		final IconData? icon = position.icon;
		final String address = _resolveAddress(context);

		return Material(
			color: AppColors.termCard,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(8),
				side: widget.selected ? 
					BorderSide(color: widget.primaryColor, width: 2) : 
					BorderSide.none
			),
			clipBehavior: Clip.antiAlias,
			child: InkWell(
				onTap: widget.onPressed == null ? 
					null : 
					() => widget.onPressed!(context, position),
				borderRadius: BorderRadius.circular(8),
				child: Padding(
					padding: const EdgeInsets.all(8),
					child: Row(
						children: [
							if (icon != null) ...[
								Icon(
									icon,
									size: 14,
									color: position.iconColor
								),
								SpacerWidths.w8
							],

							Expanded(
								child: Text(
									address,
									maxLines: 2,
									overflow: TextOverflow.ellipsis,
									style: TextStyles.caption.copyWith(
										fontWeight: FontWeight.w400,
										color: AppColors.textDark
									)
								)
							),

							SpacerWidths.w12,

							Column(
								crossAxisAlignment: CrossAxisAlignment.end,
								children: [
									Text(
										AppLocalizations.of(context,)!.trackingHistorySpeed(position.speed),
										style: TextStyles.caption
									),

									Text(
										position.time.formatUtcTimeToLocal(widget.date),
										style: TextStyles.caption.copyWith(
											fontWeight: FontWeight.w400
										)
									)
								]
							)
						]
					)
				)
			)
		);
	}
}
