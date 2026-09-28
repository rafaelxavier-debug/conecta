import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/entities/contract_product_cover.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageProductDetailPage extends StatelessWidget {
	final ContractProduct product;

	const CoverageProductDetailPage({
		super.key,
		required this.product,
	});

	@override
	Widget build(BuildContext context) {
		final l10n = AppLocalizations.of(context)!;

		return Scaffold(
			appBar: MainAppBar(
				title: product.name.isNotEmpty ? product.name : '',
				showBackButton: true,
				onBack: () => Navigator.of(context).pop(),
			),
			body: SafeArea(
				child: SingleChildScrollView(
					physics: const ClampingScrollPhysics(),
					padding: const EdgeInsets.all(20),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							if (product.description.isNotEmpty) ...[
								Text(
									product.description,
									textAlign: TextAlign.justify,
									style: TextStyles.bodySmall(
										color: AppColors.grey150,
									).copyWith(fontSize: 12),
								),

								SpacerHeights.h20,
							],

							if (product.cover.isNotEmpty) ...[
								Text(
									l10n.coverageIncludedSectionTitle,
									style: TextStyles.subtitle(color: AppColors.black),
								),

								SpacerHeights.h12,

								...product.cover.map(_buildCoverItem),
							],
						],
					),
				),
			),
		);
	}

	Widget _buildCoverItem(ContractProductCover cover) {
		return Padding(
			padding: const EdgeInsets.only(bottom: 10),
			child: RichText(
				textAlign: TextAlign.justify,
				text: TextSpan(
					style: TextStyles.bodySmall(color: AppColors.darkBorder).copyWith(
						fontSize: 12,
						height: 1.4,
					),
					children: [
						TextSpan(
							text: '• ',
							style: TextStyles.bodySmall().copyWith(
								color: AppColors.black,
								fontWeight: FontWeight.w700,
								fontSize: 12,
							),
						),

						TextSpan(
							text: cover.name,
							style: const TextStyle(
								fontWeight: FontWeight.w700,
								color: AppColors.black,
								fontSize: 12,
							),
						),

						if (cover.description.isNotEmpty) ...[
							const TextSpan(text: ' — '),

							TextSpan(
								text: cover.description,
								style: const TextStyle(
									fontWeight: FontWeight.w500,
									fontSize: 12,
									color: AppColors.black,
								),
							),
						],
					],
				),
			),
		);
	}
}
