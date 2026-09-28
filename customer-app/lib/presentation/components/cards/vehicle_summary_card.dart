import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/int_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class VehicleSummaryCard extends StatelessWidget {
	final TrackingPositionItem vehicle;
	final Color primaryColor;
	final bool selected;
	final VoidCallback? onTap, onCopyAddress, onSafeZoneTap, onHistoryTap;

	static const double _actionIconSize = 24;

	const VehicleSummaryCard({
		super.key,
		required this.vehicle,
		required this.primaryColor,
		this.selected = false,
		this.onTap,
		this.onCopyAddress,
		this.onSafeZoneTap,
		this.onHistoryTap
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return GestureDetector(
			behavior: HitTestBehavior.opaque,
			onTap: onTap,
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
				decoration: BoxDecoration(
					color: AppColors.termCard,
					borderRadius: BorderRadius.circular(16),
					border: selected ? Border.all(color: primaryColor, width: 2) : null,
					boxShadow: const [
						BoxShadow(
							color: AppColors.vehicleSummaryShadow,
							offset: Offset(0, 4),
							blurRadius: 4
						)
					]
				),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					mainAxisSize: MainAxisSize.min,
					children: [
						_header(),

						if (vehicle.address.isNotEmpty) _addressRow(),

						if (vehicle.hasTelemetry) ...[SpacerHeights.h8, _metricsRow(l10n)],

						if (vehicle.isSafeZoneEnabled) ...[
							SpacerHeights.h8,
							_safeZoneActiveRow(l10n)
						],

						SpacerHeights.h8,
						_actionsRow(l10n)
					]
				)
			)
		);
	}

	Widget _header() {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			mainAxisAlignment: MainAxisAlignment.center,
			children: [
				Text(
					vehicle.name,
					maxLines: 1,
					overflow: TextOverflow.ellipsis,
					style: TextStyles.subtitle(color: AppColors.black)
				),

				Text(
					vehicle.lastUpdatedAt.formatIsoDateTime(),
					maxLines: 1,
					overflow: TextOverflow.ellipsis,
					style: TextStyles.caption.copyWith(
						fontSize: 10,
						fontWeight: FontWeight.w300,
						height: 1.1,
						color: AppColors.black
					)
				)
			]
		);
	}

	Widget _addressRow() {
		return Row(
			children: [
				const SizedBox(
					width: 32,
					height: 32,
					child: Icon(Icons.location_on, size: 18, color: AppColors.black)
				),

				Expanded(
					child: Text(
						vehicle.address,
						maxLines: 2,
						overflow: TextOverflow.ellipsis,
						style: TextStyles.bodySmall(
							color: AppColors.black
						).copyWith(height: 1, fontWeight: FontWeight.w500)
					)
				),

				IconButton(
					onPressed: onCopyAddress,
					icon: const Icon(
						Icons.content_copy,
						size: 18,
						color: AppColors.black
					),
					padding: EdgeInsets.zero,
					constraints: const BoxConstraints.tightFor(
						width: _actionIconSize,
						height: _actionIconSize
					),
					visualDensity: VisualDensity.compact
				)
			]
		);
	}

	Widget _metricsRow(AppLocalizations l10n) {
		final List<Widget> chips = [
			_metricChip(
				iconAsset: 'assets/icons/battery.svg',
				label: vehicle.batteryPercent.formatValue(suffix: '%')
			),
			_metricChip(
				iconAsset: 'assets/icons/speed.svg',
				label: vehicle.speedKmh.formatValue(suffix: l10n.vehicleSummaryUnitKmh)
			),
			_metricChip(
				iconAsset: 'assets/icons/route.svg',
				label: vehicle.odometerKm.formatValue(
					suffix: l10n.vehicleSummaryUnitKm,
					useThousandsSeparator: true
				)
			)
		];

		return Row(
			children: _withHorizontalGap(
				chips.map((chip) => Expanded(child: chip)).toList()
			)
		);
	}

	Widget _metricChip({
		required String iconAsset,
		required String label,
		bool alert = false
	}) {
		final Color color = alert ? AppColors.alertRed : AppColors.black;

		return Container(
			height: 24,
			padding: const EdgeInsets.only(right: 8),
			decoration: BoxDecoration(
				color: AppColors.white,
				border: Border.all(color: AppColors.vehicleSummaryChipBorder),
				borderRadius: BorderRadius.circular(8)
			),
			child: Row(
				mainAxisAlignment: MainAxisAlignment.center,
				mainAxisSize: MainAxisSize.min,
				children: [
					SizedBox(
						width: _actionIconSize,
						height: _actionIconSize,
						child: Center(
							child: SvgPicture.asset(
								iconAsset,
								width: 14,
								height: 14,
								colorFilter: ColorFilter.mode(color, BlendMode.srcIn)
							)
						)
					),

					Flexible(
						child: Text(
							label,
							maxLines: 1,
							overflow: TextOverflow.ellipsis,
							style: TextStyles.caption.copyWith(
								fontSize: 10,
								fontWeight: FontWeight.w300,
								height: 1.1,
								color: color
							)
						)
					)
				]
			)
		);
	}

	Widget _safeZoneActiveRow(AppLocalizations l10n) {
		return Row(
			children: [
				const Icon(
					Icons.verified_user_outlined,
					size: 16,
					color: AppColors.statusActive
				),

				SpacerWidths.w8,

				Expanded(
					child: Text(
						l10n.vehicleSummarySafeZoneEnabled,
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
						style: TextStyles.caption.copyWith(
							fontSize: 12,
							fontWeight: FontWeight.w600,
							height: 1.1,
							color: AppColors.statusActive
						)
					)
				)
			]
		);
	}

	Widget _actionsRow(AppLocalizations l10n) {
		final List<Widget> resolvedActions = [
			_CardActionButton(
				icon: Icons.shield_outlined,
				label: l10n.vehicleSummaryButtonSafeZone,
				backgroundColor: primaryColor,
				onTap: onSafeZoneTap
			),
			_CardActionButton(
				icon: Icons.history,
				label: l10n.vehicleSummaryButtonHistory,
				backgroundColor: primaryColor,
				onTap: onHistoryTap
			)
		];

		return Row(
			children: _withHorizontalGap(
				resolvedActions.map((action) => Expanded(child: action)).toList()
			)
		);
	}

	List<Widget> _withHorizontalGap(List<Widget> children) {
		return children
			.expand((child) => [child, SpacerWidths.w8])
			.take(children.length * 2 - 1)
			.toList();
	}
}

class _CardActionButton extends StatelessWidget {
	final IconData icon;
	final String label;
	final Color backgroundColor;
	final VoidCallback? onTap;

	const _CardActionButton({
		required this.icon,
		required this.label,
		required this.backgroundColor,
		this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return Material(
			color: backgroundColor,
			borderRadius: BorderRadius.circular(24),
			child: InkWell(
				onTap: onTap,
				borderRadius: BorderRadius.circular(24),
				child: Container(
					height: 40,
					padding: const EdgeInsets.all(8),
					alignment: Alignment.center,
					child: Row(
						mainAxisAlignment: MainAxisAlignment.center,
						mainAxisSize: MainAxisSize.min,
						children: [
							Icon(
								icon,
								size: VehicleSummaryCard._actionIconSize,
								color: AppColors.black
							),

							SpacerWidths.w8,

							Flexible(
								child: Text(
									label,
									maxLines: 1,
									overflow: TextOverflow.ellipsis,
									style: TextStyles.button
								)
							)
						]
					)
				)
			)
		);
	}
}
