import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/badge/contract_status_badge.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageContractCard extends StatelessWidget {
	final Contract contract;
	final String nextReview;

	const CoverageContractCard({
		super.key,
		required this.contract,
		this.nextReview = '',
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Container(
			width: double.infinity,
			padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
			decoration: BoxDecoration(
				color: AppColors.termCard,
				borderRadius: BorderRadius.circular(12),
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Row(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						children: [
							Expanded(
								child: Text(
									'${l10n.contract}: ${contract.contractCode}',
									style: TextStyles.bodySmall(
										color: AppColors.navBarTitle,
									).copyWith(
										fontWeight: FontWeight.w600,
										fontSize: 13,
									),
									overflow: TextOverflow.ellipsis,
								),
							),

							SpacerWidths.w8,

							ContractStatusBadge(isActive: contract.isActive),
						],
					),

					SpacerHeights.h6,

					Row(
						mainAxisAlignment: MainAxisAlignment.spaceBetween,
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Expanded(
								child: Text(
									'${l10n.contractLabelValidity}: ${contract.termOfContract}',
									style: TextStyles.coverCaption.copyWith(
										color: AppColors.textGrey,
										fontWeight: FontWeight.w400,
										fontSize: 11,
									),
								),
							),

							if (nextReview.isNotEmpty) _buildNextReview(l10n),
						],
					),
				],
			),
		);
	}

	Widget _buildNextReview(AppLocalizations l10n) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.end,
			children: [
				Text(
					'${l10n.nextService}:',
					style: TextStyles.bodySmall(
						color: AppColors.textGrey,
					).copyWith(fontWeight: FontWeight.w400, fontSize: 11),
				),

				Text(
					nextReview,
					style: TextStyles.bodySmall(
						color: AppColors.textGrey,
					).copyWith(fontWeight: FontWeight.w400, fontSize: 11),
				),
			],
		);
	}
}
