import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

import 'package:aride/app/theme/text_styles.dart';

class ArideOnboardingSlide2 extends StatelessWidget {
	final String image, title;
	final List<Map<String, dynamic>> items;

	const ArideOnboardingSlide2({
		super.key,
		required this.image,
		required this.title,
		required this.items
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				Image.asset(
					image,
					width: double.infinity,
					fit: BoxFit.cover,
					alignment: Alignment.center
				),

				Expanded(
					child: SingleChildScrollView(
						physics: ClampingScrollPhysics(),
						padding: const EdgeInsets.only(bottom: 16),
						child: Column(
							children: [
								SpacerHeights.h31,

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: Text(
										title,
										style: TextStyles.h2.copyWith(
											fontSize: 24,
											fontWeight: FontWeight.w600,
											color: AppColors.primaryDark,
											height: 1.4
										),
										textAlign: TextAlign.center
									)
								),

								SpacerHeights.h22,

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: Column(
										children: items.map(_buildItemRow).toList()
									)
								)
							]
						)
					)
				)
			]
		);
	}

	Widget _buildItemRow(Map<String, dynamic> item) {
		return Padding(
			padding: const EdgeInsets.symmetric(vertical: 8),
			child: Row(
				children: [
					ClipOval(
						child: Container(
							width: 46,
							height: 46,
							color: AppColors.primary.withValues(alpha: 0.2),
							child: Image.asset(item['icon'])
						)
					),

					SpacerWidths.w16,

					Expanded(
						child: Text(
							item['text'],
							style: TextStyles.bodyMRegular.copyWith(
								fontSize: 16,
								color: AppColors.black,
								fontWeight: FontWeight.w500
							)
						)
					)
				]
			)
		);
	}
}
