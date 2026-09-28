import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ArideOnboardingSlide4 extends StatelessWidget {
	final String image, title;
	final VoidCallback onTap;
	final AppConfig appConfig;
	final List<Map<String, dynamic>> itemsSlide4;

	const ArideOnboardingSlide4({
		super.key,
		required this.image,
		required this.title,
		required this.onTap,
		required this.appConfig,
		required this.itemsSlide4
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
						physics: const ClampingScrollPhysics(),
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

								SpacerHeights.h12,

								_gridViewWidget(itemsSlide4),

								Padding(
									padding: const EdgeInsets.only(
										top: 12,
										left: 24,
										right: 24
									),
									child: MainAppButton(
										label: AppLocalizations.of(context)!.introMainButtonSlide4,
										onPressed: onTap,
										textColor: AppColors.textButton,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.none,
										backgroundColor: AppColors.primary
									)
								)
							]
						)
					)
				)
			]
		);
	}

	Widget _gridViewWidget(List<Map<String, dynamic>> items) {
		final double aspectRatioFirstRow = 1.2,
			aspectRatioSecondRow = 4 / 3;
		final int totalItems = 5,
			totalItemsFirstRow = 3,
			totalItemsSecondRow = 2;

		if (items.length < totalItems) {
			return const SizedBox.shrink();
		}

		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 16),
			child: Column(
				children: [
					Row(
						children: List.generate(
							totalItemsFirstRow,
							(index) {
								final Map<String, dynamic> item = items[index];

								return Expanded(
									child: Padding(
										padding: const EdgeInsets.all(6),
										child: AspectRatio(
											aspectRatio: aspectRatioFirstRow,
											child: _categoryItem(
												iconAsset: item['icon'] as String,
												title: item['text'] as String
											)
										)
									)
								);
							}
						)
					),

					Row(
						children: List.generate(
							totalItemsSecondRow,
							(index) {
								final Map<String, dynamic> item = items[index + totalItemsFirstRow];

								return Expanded(
									child: Padding(
										padding: const EdgeInsets.all(6),
										child: AspectRatio(
											aspectRatio: aspectRatioSecondRow,
											child: _categoryItem(
												iconAsset: item['icon'] as String,
												title: item['text'] as String
											)
										)
									)
								);
							}
						)
					)
				]
			)
		);
	}

	Widget _categoryItem({
		required String iconAsset,
		required String title
	}) {
		return Container(
			alignment: Alignment.center,
			padding: const EdgeInsets.symmetric(
				vertical: 0,
				horizontal: 0
			),
			decoration: BoxDecoration(
				color: AppColors.primary.withValues(alpha: 0.1),
				border: Border.all(
					color: AppColors.primaryMedium,
					width: 1.5
				),
				borderRadius: BorderRadius.circular(15)
			),
			child: SingleChildScrollView(
				child: Column(
					mainAxisAlignment: MainAxisAlignment.center,
					mainAxisSize: MainAxisSize.max,
					children: [
						Padding(
							padding: const EdgeInsets.all(1),
							child: Image.asset(iconAsset)
						),

						Text(
							title,
							textAlign: TextAlign.center,
							maxLines: 2,
							overflow: TextOverflow.ellipsis,
							style: TextStyles.bodyMEmphasis.copyWith(
								fontSize: 12,
								color: AppColors.black,
								fontWeight: FontWeight.w700
							)
						)
					]
				)
			)
		);
	}
}
