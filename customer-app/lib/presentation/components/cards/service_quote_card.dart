import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_monogram.dart';
import 'package:aride/presentation/components/status_pill.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/date_format_utils.dart';

class ServiceQuoteCard extends StatelessWidget {
	final ServiceQuote quote;
	final VoidCallback onTap;

	const ServiceQuoteCard({
		super.key,
		required this.quote,
		required this.onTap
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
					onTap: onTap,
					child: Container(
						padding: const EdgeInsets.all(16),
						decoration: BoxDecoration(
							borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
							boxShadow: MarketplaceStyles.cardShadow
						),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Row(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										StoreMonogram(name: quote.storeName, size: 44),

										SpacerWidths.w12,

										Expanded(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													Text(
														quote.storeName,
														maxLines: 1,
														overflow: TextOverflow.ellipsis,
														style: TextStyles.cardHeading()
													),

													SpacerHeights.h2,

													if (quote.vehicle.isNotEmpty)
														Text(
															quote.vehicle,
															maxLines: 1,
															overflow: TextOverflow.ellipsis,
															style: TextStyles.meta()
														)
												]
											)
										),

										SpacerWidths.w8,

										StatusPill(
											label: quote.getStatusLabel(l10n),
											background: quote.statusBackground,
											foreground: quote.statusForeground
										)
									]
								),

								SpacerHeights.h12,

								Row(
									children: [
										Text(
											DateFormatUtils.toDateBr(quote.sentAt),
											style: TextStyles.meta()
										),

										const Spacer(),

										Text(
											CurrencyUtils.toCurrency(quote.totalValue),
											style: TextStyles.cardHeading()
										),

										const Icon(
											Icons.chevron_right,
											color: AppColors.textSecondary
										)
									]
								)
							]
						)
					)
				)
			)
		);
	}
}
