import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_history_item.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_monogram.dart';
import 'package:aride/presentation/components/status_pill.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/date_format_utils.dart';

class ServiceHistoryCard extends StatelessWidget {
	final ServiceHistoryItem item;

	const ServiceHistoryCard({
		super.key,
		required this.item
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Padding(
			padding: const EdgeInsets.only(bottom: 12),
			child: Material(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
				child: InkWell(
					borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
					onTap: item.isServiceOrder ?
						() => context.pushScheduleServiceOrderDetails(
							serviceOrderId: item.id
						) :
						null,
					child: Container(
						padding: const EdgeInsets.all(16),
						decoration: BoxDecoration(
							borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
							boxShadow: MarketplaceStyles.cardShadow
						),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								_header(l10n),

								SpacerHeights.h12,

								_footer()
							]
						)
					)
				)
			)
		);
	}

	Widget _header(AppLocalizations l10n) {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				StoreMonogram(name: item.storeName, size: 44),

				SpacerWidths.w12,

				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								item.getServiceLabel(l10n),
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.cardHeading()
							),

							SpacerHeights.h2,

							Text(
								item.storeName,
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.meta()
							),

							if (item.vehicleLabel.isNotEmpty)
								Text(
									item.vehicleLabel,
									maxLines: 1,
									overflow: TextOverflow.ellipsis,
									style: TextStyles.meta()
								)
						]
					)
				),

				SpacerWidths.w8,

				StatusPill(
					label: item.getStatusLabel(l10n),
					background: item.statusBackground,
					foreground: item.statusForeground
				)
			]
		);
	}

	Widget _footer() {
		return Row(
			children: [
				Text(
					DateFormatUtils.toDateBr(item.date),
					style: TextStyles.meta()
				),

				const Spacer(),

				if (item.isServiceOrder) ...[
					Text(
						CurrencyUtils.toCurrency(item.totalValue),
						style: TextStyles.cardHeading()
					),

					const Icon(
						Icons.chevron_right,
						color: AppColors.textSecondary
					)
				]
			]
		);
	}
}
