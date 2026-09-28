import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_monogram.dart';
import 'package:aride/presentation/components/dashed_divider.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/status_pill.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/date_format_utils.dart';

class ServiceAppointmentCard extends StatelessWidget {
	final ServiceAppointment appointment;
	final VoidCallback onCancel, onAcceptReschedule, onRefuseReschedule;

	const ServiceAppointmentCard({
		super.key,
		required this.appointment,
		required this.onCancel,
		required this.onAcceptReschedule,
		required this.onRefuseReschedule
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Padding(
			padding: const EdgeInsets.only(bottom: 12),
			child: Container(
				padding: const EdgeInsets.all(16),
				decoration: BoxDecoration(
					color: AppColors.white,
					borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
					boxShadow: MarketplaceStyles.cardShadow
				),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						_header(l10n),

						SpacerHeights.h12,

						Row(
							children: [
								const Icon(
									Icons.event_outlined,
									size: 16,
									color: AppColors.textSecondary
								),

								SpacerWidths.w8,

								Text(
									DateFormatUtils.toDateTimeBr(appointment.dateTime),
									style: TextStyles.meta(color: AppColors.black)
								)
							]
						),

						if (appointment.hasRescheduleProposal) ...[
							SpacerHeights.h12,

							_rescheduleBanner(l10n)
						],

						if (appointment.canCancel && !appointment.hasRescheduleProposal) ...[
							SpacerHeights.h12,

							const DashedDivider(),

							SpacerHeights.h12,

							MainAppButton(
								label: l10n.scheduleServiceAppointmentCancel,
								onPressed: onCancel,
								textColor: AppColors.black,
								borderColor: AppColors.inputBorder,
								borderRadius: 24,
								type: MainButtonType.small,
								fontSize: 12
							)
						]
					]
				)
			)
		);
	}

	Widget _header(AppLocalizations l10n) {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				StoreMonogram(name: appointment.storeName, size: 44),

				SpacerWidths.w12,

				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								appointment.getServiceLabel(l10n),
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.cardHeading()
							),

							SpacerHeights.h2,

							Text(
								appointment.storeName,
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.meta()
							),

							if (appointment.vehicleLabel.isNotEmpty)
								Text(
									appointment.vehicleLabel,
									maxLines: 1,
									overflow: TextOverflow.ellipsis,
									style: TextStyles.meta()
								)
						]
					)
				),

				SpacerWidths.w8,

				StatusPill(
					label: appointment.getStatusLabel(l10n),
					background: appointment.statusBackground,
					foreground: appointment.statusForeground
				)
			]
		);
	}

	Widget _rescheduleBanner(AppLocalizations l10n) {
		return Container(
			padding: const EdgeInsets.all(14),
			decoration: BoxDecoration(
				color: AppColors.yellowTint,
				borderRadius: BorderRadius.circular(14),
				border: Border.all(color: AppColors.yellow100)
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text(
						l10n.scheduleServiceRescheduleTitle,
						style: TextStyles.meta(
							color: AppColors.black
						).copyWith(fontWeight: FontWeight.w700)
					),

					SpacerHeights.h8,

					Text(
						DateFormatUtils.toDateTimeBr(appointment.dateTime),
						style: TextStyles.meta().copyWith(
							decoration: TextDecoration.lineThrough
						)
					),

					Text(
						DateFormatUtils.toDateTimeBr(appointment.rescheduleProposal),
						style: TextStyles.cardHeading()
					),

					SpacerHeights.h12,

					Row(
						children: [
							Expanded(
								child: MainAppButton(
									label: l10n.scheduleServiceRescheduleAccept,
									onPressed: onAcceptReschedule,
									backgroundColor: AppColors.black,
									textColor: AppColors.yellow100,
									borderRadius: 24,
									type: MainButtonType.small,
									fontSize: 12,
									width: null
								)
							),

							SpacerWidths.w8,

							Expanded(
								child: MainAppButton(
									label: l10n.scheduleServiceRescheduleRefuse,
									onPressed: onRefuseReschedule,
									textColor: AppColors.black,
									borderColor: AppColors.black,
									borderRadius: 24,
									type: MainButtonType.small,
									fontSize: 12,
									width: null
								)
							)
						]
					)
				]
			)
		);
	}
}
