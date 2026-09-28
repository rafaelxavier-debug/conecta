import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/entities/contract_product_cover.dart';
import 'package:aride/domain/entities/plan.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/coverage/coverage_category_item_card.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageContent extends StatelessWidget {
	final Contract contract;
	final List<ContractProduct> products;
	final Widget contractWidget;

	const CoverageContent({
		super.key,
		required this.contract,
		required this.products,
		required this.contractWidget
	});

	@override
	Widget build(BuildContext context) {
		final l10n = AppLocalizations.of(context)!;
		final bool hasClub = contract.plan?.hasClub ?? false;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				contractWidget,

				SpacerHeights.h24,

				if (hasClub || products.isNotEmpty) ...[
					Text(
						l10n.coverageProductsSectionTitle,
						style: TextStyles.subtitle().copyWith(
							color: AppColors.black,
							fontWeight: FontWeight.w700,
							fontSize: 12
						)
					),

					SpacerHeights.h16
				],

				if (hasClub) ...[_buildClubItem(context, l10n)],

				...products.map(
					(product) => CoverageCategoryItemCard(
						categoryName: product.productCategoryName.isNotEmpty ?
							product.productCategoryName :
							product.name,
						description: product.description,
						onTap: () => context.pushCoverageProductDetail(product: product)
					)
				)
			]
		);
	}

	Widget _buildClubItem(BuildContext context, AppLocalizations l10n) {
		final Plan?plan = contract.plan;
		final String clubName = (plan?.clubName.isNotEmpty ?? false) ?
			plan!.clubName :
			l10n.coverageClubDefaultTitle;
		final String clubDesc = plan?.clubDescription ?? '';

		return CoverageCategoryItemCard(
			categoryName: clubName,
			description: clubDesc,
			onTap: () => context.pushCoverageProductDetail(
				product: ContractProduct(
					name: clubName,
					description: clubDesc,
					productCategoryName: clubName,
					cover: (plan?.clubCovers ?? []).map(
						(covers) => ContractProductCover(
							name: covers.name,
							description: covers.description,
							icon: covers.iconClass
						)
					).toList()
				)
			)
		);
	}
}
