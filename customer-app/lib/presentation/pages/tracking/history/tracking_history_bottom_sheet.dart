import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/entities/tracking/history_position_item.dart';
import 'package:aride/domain/entities/tracking/tracking_history_day.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/presentation/pages/tracking/history/tracking_history_header_delegate.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_position_card.dart';

class TrackingHistoryBottomSheet extends StatelessWidget {
	static const double _pinnedHeaderExtent = 112;
	static const Duration _collapseAnimationDuration = Duration(milliseconds: 250);

	final String vehicleName, periodLabel;
	final Color primaryColor;
	final double initialHeightFactor;
	final DraggableScrollableController? controller;
	final List<TrackingHistoryDay> history;
	final VoidCallback onPeriodPressed;
	final Widget? statusContent;
	final int? selectedPositionId;
	final String? Function(int positionId)? resolvedAddressFor;
	final ValueChanged<HistoryPositionItem>? onAddressNeeded;
	final ValueChanged<HistoryPositionItem>? onPositionPressed;

	const TrackingHistoryBottomSheet({
		super.key,
		required this.vehicleName,
		required this.periodLabel,
		required this.primaryColor,
		required this.initialHeightFactor,
		required this.history,
		required this.onPeriodPressed,
		this.controller,
		this.statusContent,
		this.selectedPositionId,
		this.resolvedAddressFor,
		this.onAddressNeeded,
		this.onPositionPressed
	});

	@override
	Widget build(BuildContext context) {
		return DraggableScrollableSheet(
			controller: controller,
			initialChildSize: initialHeightFactor,
			minChildSize: initialHeightFactor,
			maxChildSize: 1,
			snap: true,
			snapSizes: [initialHeightFactor, 1],
			builder: (context, scrollController) {
				return Material(
					color: AppColors.white,
					clipBehavior: Clip.antiAlias,
					borderRadius: const BorderRadius.vertical(
						top: Radius.circular(16)
					),
					child: CustomScrollView(
						controller: scrollController,
						cacheExtent: 0,
						slivers: [
							SliverPersistentHeader(
								pinned: true,
								delegate: TrackingHistoryHeaderDelegate(
									extent: _pinnedHeaderExtent,
									child: GestureDetector(
										key: const ValueKey<String>('tracking-history-drag-handle'),
										behavior: HitTestBehavior.opaque,
										onVerticalDragUpdate: _onHeaderDragUpdate,
										onVerticalDragEnd: _onHeaderDragEnd,
										child: ColoredBox(
											color: AppColors.white,
											child: Padding(
												padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
												child: Column(
													children: [
														Center(
															child: Container(
																width: 77,
																height: 3,
																decoration: BoxDecoration(
																	color: AppColors.trackingMapControlBorder,
																	borderRadius: BorderRadius.circular(2)
																)
															)
														),

														SpacerHeights.h16,

														_buildHeader(context)
													]
												)
											)
										)
									)
								)
							),

							if (statusContent != null)
								SliverPadding(
									padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
									sliver: SliverToBoxAdapter(child: statusContent)
								)
							else
								SliverPadding(
									padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
									sliver: SliverList(
										delegate: SliverChildListDelegate(_buildHistoryItems())
									)
								)
						]
					)
				);
			}
		);
	}

	void _onHeaderDragUpdate(DragUpdateDetails details) {
		if (controller?.isAttached != true) return;

		controller!.jumpTo(
			controller!
				.pixelsToSize(controller!.pixels - details.delta.dy)
				.clamp(initialHeightFactor, 1)
				.toDouble()
		);
	}

	void _onHeaderDragEnd(DragEndDetails details) {
		if (controller?.isAttached != true) return;

		final double velocity = details.primaryVelocity ?? 0;

		controller!.animateTo(
			velocity < -200
				? 1
				: velocity > 200
				? initialHeightFactor
				: controller!.size >= (initialHeightFactor + 1) / 2
				? 1
				: initialHeightFactor,
			duration: _collapseAnimationDuration,
			curve: Curves.easeOut
		);
	}

	Future<void> _onPositionPressed(
		BuildContext context,
		HistoryPositionItem position
	) async {
		if (controller?.isAttached == true) {
			await controller!.animateTo(
				initialHeightFactor,
				duration: _collapseAnimationDuration,
				curve: Curves.easeOut
			);
		}
		if (!context.mounted) return;

		await Scrollable.ensureVisible(
			context,
			alignment: 0.5,
			duration: _collapseAnimationDuration,
			curve: Curves.easeOut
		);
		if (!context.mounted) return;

		onPositionPressed?.call(position);
	}

	List<Widget> _buildHistoryItems() {
		return [
			for (final TrackingHistoryDay day in history) ...[
				_buildDayTitle(day.date),

				SpacerHeights.h16,

				for (int index = 0; index < day.positions.length; index++) ...[
					TrackingHistoryPositionCard(
						key: ValueKey<String>(
							'tracking-history-position-${day.date}-${day.positions[index].id}-$index'
						),
						position: day.positions[index],
						date: day.date,
						primaryColor: primaryColor,
						selected: selectedPositionId == day.positions[index].id,
						resolvedAddress: resolvedAddressFor?.call(day.positions[index].id),
						onAddressNeeded: onAddressNeeded,
						onPressed: onPositionPressed == null ? 
							null : 
							_onPositionPressed
					),

					if (index < day.positions.length - 1) SpacerHeights.h16
				],

				SpacerHeights.h16
			]
		];
	}

	Widget _buildHeader(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.stretch,
			children: [
				Align(
					alignment: Alignment.centerRight,
					child: Material(
						color: primaryColor,
						borderRadius: BorderRadius.circular(24),
						child: InkWell(
							onTap: onPeriodPressed,
							borderRadius: BorderRadius.circular(24),
							child: Padding(
								padding: const EdgeInsets.only(left: 10),
								child: Row(
									mainAxisSize: MainAxisSize.min,
									children: [
										ConstrainedBox(
											constraints: const BoxConstraints(maxWidth: 190),
											child: Text(
												periodLabel,
												maxLines: 1,
												overflow: TextOverflow.ellipsis,
												style: TextStyles.caption.copyWith(
													fontWeight: FontWeight.w500
												)
											)
										),

										ConstrainedBox(
											constraints: const BoxConstraints.tightFor(
												width: 24,
												height: 24,
											),
											child: const Icon(
												Icons.arrow_drop_down,
												size: 18
											)
										)
									]
								)
							)
						)
					)
				),

				SpacerHeights.h8,

				Container(
					padding: const EdgeInsets.only(bottom: 8),
					decoration: const BoxDecoration(
						border: Border(
							bottom: BorderSide(
								color: AppColors.trackingMapControlBorder
							)
						)
					),
					child: Text(
						vehicleName.isEmpty
							? AppLocalizations.of(context)!.trackingHistoryVehicle
							: vehicleName,
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
						style: TextStyles
							.title(color: AppColors.textDark)
							.copyWith(fontWeight: FontWeight.w500)
					)
				)
			]
		);
	}

	Widget _buildDayTitle(String date) {
		final DateTime? parsedDate = DateTime.tryParse(date);
		final String label = parsedDate == null ? 
			date : 
			DateFormat(StringConstants.dateFormatBr).format(parsedDate);

		return Text(
			label,
			textAlign: TextAlign.center,
			style: TextStyles.title(color: AppColors.textDark)
		);
	}
}
