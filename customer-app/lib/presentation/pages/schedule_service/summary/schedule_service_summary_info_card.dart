import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:flutter/material.dart';

import 'package:aride/presentation/components/dashed_divider.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceSummaryInfoItem {
	final IconData icon;
	final String label;

	const ScheduleServiceSummaryInfoItem({
		required this.icon,
		required this.label
	});
}

class ScheduleServiceSummaryInfoCard extends StatelessWidget {
	final List<ScheduleServiceSummaryInfoItem> items;
	final Widget? header;

	const ScheduleServiceSummaryInfoCard({
		super.key,
		required this.items,
		this.header
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
			decoration: BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
				boxShadow: MarketplaceStyles.cardShadow
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					if (header != null) ...[
						header!,

						SpacerHeights.h12,

						const DashedDivider(),

						SpacerHeights.h4
					],

					...items.map((item) => Padding(
					padding: const EdgeInsets.symmetric(vertical: 8),
					child: Row(
						crossAxisAlignment: CrossAxisAlignment.center,
						children: [
							Container(
								width: 32,
								height: 32,
								decoration: BoxDecoration(
									color: AppColors.yellowTint,
									borderRadius: BorderRadius.circular(10)
								),
								child: Icon(
									item.icon,
									size: 16,
									color: AppColors.black
								)
							),

							SpacerWidths.w12,

							Expanded(
								child: Text(
									item.label,
									style: TextStyles.meta(
										color: AppColors.black
									)
								)
							)
						]
					)
				))
				]
			)
		);
	}
}
