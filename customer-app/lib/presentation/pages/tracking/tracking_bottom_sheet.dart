import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/cards/vehicle_summary_card.dart';
import 'package:aride/presentation/components/dialogs/safe_zone_dialog.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class TrackingBottomSheetCallbacks {
	final ValueChanged<TrackingPositionItem> onPositionSelected,
		onAddressCopied,
		onSafeZoneActionClicked,
		onHistoryActionClicked;
	final void Function(TrackingPositionItem vehicle, int radius) onEnableAnchor;
	final ValueChanged<TrackingPositionItem> onDisableAnchor;
	final GlobalKey Function(int positionId) getPositionKey;
	final ValueChanged<List<TrackingPositionItem>> onPositionsChanged;
	final bool Function() shouldScrollSelectedPositionToTop;

	const TrackingBottomSheetCallbacks({
		required this.onPositionSelected,
		required this.onAddressCopied,
		required this.onSafeZoneActionClicked,
		required this.onHistoryActionClicked,
		required this.onEnableAnchor,
		required this.onDisableAnchor,
		required this.getPositionKey,
		required this.onPositionsChanged,
		required this.shouldScrollSelectedPositionToTop
	});
}

class TrackingBottomSheet extends StatefulWidget {
	final Color primaryColor;
	final double initialHeightFactor;
	final ValueListenable<bool> anchorLoadingListenable;
	final List<TrackingPositionItem> positions;
	final int? selectedPositionId;
	final int selectedPositionVersion;
	final TrackingBottomSheetCallbacks callbacks;

	const TrackingBottomSheet({
		super.key,
		required this.primaryColor,
		required this.initialHeightFactor,
		required this.anchorLoadingListenable,
		required this.positions,
		required this.selectedPositionId,
		required this.selectedPositionVersion,
		required this.callbacks
	});

	@override
	State<TrackingBottomSheet> createState() => _TrackingBottomSheetState();
}

class _TrackingBottomSheetState extends State<TrackingBottomSheet> {
	@override
	void didUpdateWidget(covariant TrackingBottomSheet oldWidget) {
		super.didUpdateWidget(oldWidget);

		widget.callbacks.onPositionsChanged(widget.positions);

		if (oldWidget.selectedPositionVersion == widget.selectedPositionVersion) return;
		if (!widget.callbacks.shouldScrollSelectedPositionToTop()) return;

		_scrollSelectedPositionToTop();
	}

	@override
	Widget build(BuildContext context) {
		return DraggableScrollableSheet(
			initialChildSize: widget.initialHeightFactor,
			minChildSize: widget.initialHeightFactor,
			maxChildSize: 1,
			snap: true,
			snapSizes: [widget.initialHeightFactor, 1],
			builder: (context, scrollController) {
				return _buildContent(scrollController);
			}
		);
	}

	Widget _buildContent(ScrollController scrollController) {
		return DecoratedBox(
			decoration: const BoxDecoration(
				borderRadius: BorderRadius.vertical(
					top: Radius.circular(24)
				),
				boxShadow: [
					BoxShadow(
						color: AppColors.trackingBottomSheetShadow,
						offset: Offset(0, -4),
						blurRadius: 4
					)
				]
			),
			child: Material(
				color: AppColors.white,
				borderRadius: const BorderRadius.vertical(
					top: Radius.circular(24)
				),
				clipBehavior: Clip.antiAlias,
				child: Column(
					children: [
						_buildHandle(scrollController),
						_buildVehicleList()
					]
				)
			)
		);
	}

	Widget _buildHandle(ScrollController scrollController) {
		return SizedBox(
			height: 35,
			child: ListView(
				controller: scrollController,
				physics: const ClampingScrollPhysics(),
				padding: EdgeInsets.zero,
				children: [
					SizedBox(
						height: 35,
						child: Center(
							child: Container(
								width: 74,
								height: 3,
								decoration: BoxDecoration(
									color: AppColors.trackingMapControlBorder,
									borderRadius: BorderRadius.circular(2)
								)
							)
						)
					)
				]
			)
		);
	}

	Widget _buildVehicleList() {
		return Expanded(
			child: SingleChildScrollView(
				primary: false,
				padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
				child: Column(
					children: [
						for (int index = 0; index < widget.positions.length; index++) ...[
							_buildVehicleCard(widget.positions[index]),

							if (index < widget.positions.length - 1)
							SpacerHeights.h16
						]
					]
				)
			)
		);
	}

	Widget _buildVehicleCard(TrackingPositionItem position) {
		return VehicleSummaryCard(
			key: widget.callbacks.getPositionKey(position.positionId),
			vehicle: position,
			primaryColor: widget.primaryColor,
			selected: widget.selectedPositionId == position.positionId,
			onTap: () => widget.callbacks.onPositionSelected(position),
			onCopyAddress: () => _copyAddress(context, position),
			onHistoryTap: () => widget.callbacks.onHistoryActionClicked(position),
			onSafeZoneTap: () => _showSafeZoneDialog(context, position)
		);
	}

	Future<void> _copyAddress(
		BuildContext context,
		TrackingPositionItem position
	) async {
		final String address = position.address.trim();
		if (address.isEmpty) return;

		await Clipboard.setData(ClipboardData(text: address));
		widget.callbacks.onAddressCopied(position);

		if (!context.mounted) return;

		context.showSnackBar(
			SnackBarConfig(
				message: AppLocalizations.of(context)!.trackingAddressCopied
			)
		);
	}

	Future<void> _showSafeZoneDialog(
		BuildContext context,
		TrackingPositionItem position
	) async {
		if (!context.mounted) return;
		widget.callbacks.onSafeZoneActionClicked(position);

		await showDialog<bool>(
			context: context,
			builder: (_) => SafeZoneDialog(
				vehicle: position,
				primaryColor: widget.primaryColor,
				isLoadingListenable: widget.anchorLoadingListenable,
				onEnableAnchor: (radius) {
					widget.callbacks.onEnableAnchor(position, radius);
				},
				onDisableAnchor: () {
					widget.callbacks.onDisableAnchor(position);
				}
			)
		);
	}

	void _scrollSelectedPositionToTop() {
		final int? selectedPositionId = widget.selectedPositionId;
		if (selectedPositionId == null) return;

		WidgetsBinding.instance.addPostFrameCallback((_) {
			if (!mounted) return;

			final BuildContext? selectedPositionContext = widget.callbacks.getPositionKey(selectedPositionId).currentContext;
			if (selectedPositionContext == null) return;

			Scrollable.ensureVisible(
				selectedPositionContext,
				duration: const Duration(milliseconds: 300),
				curve: Curves.easeOutCubic,
				alignment: 0
			);
		});
	}
}
