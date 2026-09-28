import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_monogram.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceStoreSelector extends StatelessWidget {
	final Store? store;
	final AppConfig appConfig;
	final AppLocalizations l10n;
	final VoidCallback onTap;

	const ScheduleServiceStoreSelector({
		super.key,
		required this.store,
		required this.appConfig,
		required this.l10n,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: Container(
				decoration: BoxDecoration(
					color: AppColors.white,
					borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
					border: store != null ? 
						Border.all(
							color: AppColors.yellow100,
							width: 2
						) : 
						null,
					boxShadow: store != null ? 
						null : 
						MarketplaceStyles.cardShadow
				),
				padding: const EdgeInsets.all(12),
				child: Row(
					children: [
						store != null ?
							StoreMonogram(name: store!.tradeName) :
							Container(
								width: 40,
								height: 40,
								decoration: BoxDecoration(
									color: AppColors.yellowTint,
									borderRadius: BorderRadius.circular(12)
								),
								child: const Icon(
									Icons.storefront_outlined,
									size: 20,
									color: AppColors.black
								)
							),

						SpacerWidths.w12,

						Expanded(
							child: Column(
								crossAxisAlignment: CrossAxisAlignment.start,
								children: [
									if (store != null) ...[
										Text(
											store!.tradeName,
											maxLines: 1,
											overflow: TextOverflow.ellipsis,
											style: TextStyles.cardHeading()
										),

										Text(
											store!.address,
											maxLines: 1,
											overflow: TextOverflow.ellipsis,
											style: TextStyles.meta()
										)
									] else
										Text(
											l10n.scheduleServiceCalendarSelectStore,
											style: TextStyles.meta(
												color: AppColors.black
											).copyWith(fontWeight: FontWeight.w600)
										)
								]
							)
						),

						const Icon(
							Icons.chevron_right,
							color: AppColors.textSecondary
						)
					]
				)
			)
		);
	}
}
