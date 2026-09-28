import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/coverage/coverage_expandable_description.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class CoverageCategoryItemCard extends StatelessWidget {
	final String categoryName;
	final String description;
	final VoidCallback onTap;

	const CoverageCategoryItemCard({
		super.key,
		required this.categoryName,
		this.description = '',
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return InkWell(
			onTap: onTap,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Padding(
						padding: const EdgeInsets.symmetric(vertical: 4),
						child: Row(
							crossAxisAlignment: CrossAxisAlignment.center,
							children: [
								Expanded(
									child: Text(
										categoryName,
										style: TextStyles.bodyMEmphasis.copyWith(
											color: AppColors.black,
											fontWeight: FontWeight.w700,
											fontSize: 16
										)
									)
								),

								const Icon(
									Icons.arrow_right,
									color: AppColors.black,
									size: 24
								)
							]
						)
					),

					if (description.isNotEmpty) ...[
						SpacerHeights.h4,

						CoverageExpandableDescription(
							description: description
						)
					],

					SpacerHeights.h12,

					Divider(
						height: 1,
						thickness: 1,
						color: AppColors.grey150
					),

					SpacerHeights.h12
				]
			)
		);
	}
}
