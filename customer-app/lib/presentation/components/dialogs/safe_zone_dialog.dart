import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/custom_divider.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SafeZoneDialog extends StatefulWidget {
	final TrackingPositionItem vehicle;
	final Color primaryColor;
	final ValueListenable<bool> isLoadingListenable;
	final ValueChanged<int> onEnableAnchor;
	final VoidCallback onDisableAnchor;

	const SafeZoneDialog({
		super.key,
		required this.vehicle,
		required this.primaryColor,
		required this.isLoadingListenable,
		required this.onEnableAnchor,
		required this.onDisableAnchor
	});

	@override
	State<SafeZoneDialog> createState() => _SafeZoneDialogState();
}

class _SafeZoneDialogState extends State<SafeZoneDialog> {
	static const int _minRadius = 50,
		_maxRadius = 500;

	double _radius = 0;

	bool get _isEnabled => widget.vehicle.isSafeZoneEnabled;

	@override
	void initState() {
		super.initState();

		_radius = widget.vehicle.safeZoneRadiusMeters
			.clamp(_minRadius, _maxRadius)
			.toDouble();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ValueListenableBuilder<bool>(
			valueListenable: widget.isLoadingListenable,
			builder: (context, isLoading, _) {
				return Dialog(
					shape: RoundedRectangleBorder(
						borderRadius: BorderRadius.circular(16)
					),
					elevation: 0,
					backgroundColor: AppColors.white,
					child: Padding(
						padding: const EdgeInsets.only(
							left: 24,
							right: 24,
							bottom: 24
						),
						child: Column(
							mainAxisSize: MainAxisSize.min,
							crossAxisAlignment: CrossAxisAlignment.stretch,
							children: [
								_header(isLoading),

								if (_isEnabled)
									_disableContent(l10n)
								else
									_enableContent(l10n, isLoading),

								SpacerHeights.h16,

								_actionButton(l10n, isLoading),

								SpacerHeights.h16,

								_cancelButton(l10n, isLoading)
							]
						)
					)
				);
			}
		);
	}

	Widget _header(bool isLoading) {
		return Column(
			children: [
				SizedBox(
					height: 48,
					child: Align(
						alignment: Alignment.centerRight,
						child: IconButton(
							onPressed: isLoading ?
								null :
								() => Navigator.of(context).pop(),
							icon: const Icon(
								Icons.close,
								color: AppColors.black
							)
						)
					)
				),
				const CustomDivider()
			]
		);
	}

	Widget _disableContent(AppLocalizations l10n) {
		return Column(
			children: [
				SpacerHeights.h16,

				Container(
					width: 40,
					height: 40,
					decoration: const BoxDecoration(
						color: AppColors.safeZoneWarning,
						shape: BoxShape.circle
					),
					child: const Icon(
						Icons.warning_amber_outlined,
						color: AppColors.black,
						size: 24
					)
				),

				SpacerHeights.h16,

				_title(l10n.safeZoneDeactivateTitle),

				SpacerHeights.h16,

				_description(l10n.safeZoneDeactivateDescription)
			]
		);
	}

	Widget _enableContent(AppLocalizations l10n, bool isLoading) {
		return Column(
			children: [
				SpacerHeights.h16,

				_title(l10n.safeZoneTitle),

				SpacerHeights.h16,

				_description(
					l10n.safeZoneAddress(widget.vehicle.address),
					fontWeight: FontWeight.w400
				),

				SpacerHeights.h16,

				_description(l10n.safeZoneRadiusLabel),

				SpacerHeights.h16,

				_radiusSelector(l10n, isLoading),

				SpacerHeights.h16,

				_description(l10n.safeZoneNotificationDescription)
			]
		);
	}

	Widget _title(String text) {
		return Text(
			text,
			textAlign: TextAlign.center,
			style: TextStyles.bodyMEmphasis.copyWith(
				fontSize: 16,
				color: AppColors.black
			)
		);
	}

	Widget _description(
		String text, {
		FontWeight fontWeight = FontWeight.w600
		}
	) {
		return Text(
			text,
			textAlign: TextAlign.center,
			style: TextStyles.bodySmall(
				color: AppColors.black,
			).copyWith(
				fontSize: 12,
				fontWeight: fontWeight
			)
		);
	}

	Widget _radiusSelector(AppLocalizations l10n, bool isLoading) {
		return Container(
			padding: const EdgeInsets.all(8),
			decoration: BoxDecoration(
				color: AppColors.termCard,
				borderRadius: BorderRadius.circular(8)
			),
			child: Column(
				children: [
					SliderTheme(
						data: SliderTheme.of(context).copyWith(
							activeTrackColor: widget.primaryColor,
							inactiveTrackColor: AppColors.border,
							thumbColor: widget.primaryColor,
							overlayShape: SliderComponentShape.noOverlay,
							trackHeight: 4
						),
						child: Slider(
							min: _minRadius.toDouble(),
							max: _maxRadius.toDouble(),
							value: _radius,
							onChanged: isLoading ?
								null :
								(value) {
									setState(() => _radius = value);
								}
						)
					),

					Row(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						children: [
							_radiusLimit(
								l10n.safeZoneMinimum,
								l10n.safeZoneMeters(_minRadius)
							),

							_radiusLimit(
								l10n.safeZoneMaximum,
								l10n.safeZoneMeters(_maxRadius)
							)
						]
					)
				]
			)
		);
	}

	Widget _radiusLimit(String label, String value) {
		return Column(
			children: [
				Text(
					label,
					style: TextStyles
						.bodySmall(color: AppColors.black)
						.copyWith(fontWeight: FontWeight.w600)
				),
				Text(
					value,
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

	Widget _actionButton(AppLocalizations l10n, bool isLoading) {
		final String label = _isEnabled ?
			(isLoading ? l10n.safeZoneDeactivating : l10n.safeZoneDeactivate) :
			(isLoading ? l10n.safeZoneActivating : l10n.safeZoneActivate);

		return GestureDetector(
			onTap: isLoading ? null : _submit,
			child: Container(
				height: 40,
				decoration: BoxDecoration(
					color: isLoading ?
						AppColors.goldSnackBar :
						widget.primaryColor,
					borderRadius: BorderRadius.circular(24)
				),
				alignment: Alignment.center,
				child: Row(
					mainAxisAlignment: MainAxisAlignment.center,
					mainAxisSize: MainAxisSize.min,
					children: [
						if (isLoading) ...[
							const SizedBox(
								width: 18,
								height: 18,
								child: CircularProgressIndicator(
									color: AppColors.black,
									strokeWidth: 2
								)
							),

							SpacerWidths.w8
						],

						Text(label, style: TextStyles.button)
					]
				)
			)
		);
	}

	Widget _cancelButton(AppLocalizations l10n, bool isLoading) {
		return GestureDetector(
			onTap: isLoading ?
				null :
				() => Navigator.of(context).pop(),
			child: Container(
				height: 40,
				decoration: BoxDecoration(
					color: AppColors.white,
					border: Border.all(
						color: widget.primaryColor,
						width: 2
					),
					borderRadius: BorderRadius.circular(24)
				),
				alignment: Alignment.center,
				child: Text(l10n.safeZoneCancel, style: TextStyles.button)
			)
		);
	}

	void _submit() {
		if (_isEnabled) {
			widget.onDisableAnchor();

			return;
		}

		widget.onEnableAnchor(_radius.round());
	}
}
