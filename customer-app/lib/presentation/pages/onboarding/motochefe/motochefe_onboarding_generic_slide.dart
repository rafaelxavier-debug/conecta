import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/app/theme/text_styles.dart';

class MotochefeOnboardingGenericSlide extends StatelessWidget {
	final String description, logoPath, yellowTitle, whiteTitle;
	final String? image, warning;
	final List<String>? items;

	const MotochefeOnboardingGenericSlide({
		super.key,
		this.image,
		required this.logoPath,
		required this.yellowTitle,
		required this.whiteTitle,
		required this.description,
		this.warning,
		this.items
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			child: Column(
				children: [
					_buildHeaderImage(
						image: image,
						items: items
					),

					RichText(
						textAlign: TextAlign.center,
						text: TextSpan(
							text: yellowTitle,
							style: TextStyles.bodyMEmphasis.copyWith(
								color: AppColors.primary,
								fontSize: 32
							),
							children: [
								TextSpan(
									text: '\n$whiteTitle',
									style: TextStyles.bodyMEmphasis.copyWith(
										color: AppColors.white,
										fontSize: 32
									)
								)
							]
						)
					),

					SpacerHeights.h16,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
							description,
							style: TextStyles.bodyMRegular,
							textAlign: TextAlign.center
						)
					),

					SpacerHeights.h24,

					if (items != null && items!.isNotEmpty)
						...items!.map(
							(item) => Container(
								width: double.infinity,
								margin: const EdgeInsets.only(
									bottom: 12,
									left: 12,
									right: 12
								),
								padding: const EdgeInsets.symmetric(
									horizontal: 24,
									vertical: 12
								),
								decoration: BoxDecoration(
									color: AppColors.grey150.withOpacity(0.6),
									borderRadius: BorderRadius.circular(100)
								),
								child: Row(
									crossAxisAlignment: CrossAxisAlignment.center,
									children: [
										Container(
											width: 36,
											height: 36,
											margin: const EdgeInsets.only(top: 2),
											decoration: BoxDecoration(
												color: AppColors.primary,
												shape: BoxShape.circle
											),
											child: const Icon(
												Icons.check_circle_outline,
												color: Colors.black,
												size: 28
											)
										),

										SpacerWidths.w8,

										Expanded(
											child: Text(
												item,
												style: TextStyles.bodyMEmphasis.copyWith(
													color: Colors.white,
													fontSize: 14,
													fontWeight: FontWeight.w700
												)
											)
										)
									]
								)
							)
						),

					if (warning != null)
						Padding(
							padding: const EdgeInsets.symmetric(
								horizontal: 24,
								vertical: 12
							),
							child: Text(
								warning!,
								style: TextStyles.h2,
								textAlign: TextAlign.center
							)
						)
				]
			)
		);
	}

	Widget _buildHeaderImage({
		required String? image,
		required List<String>? items
	}) {
		final bool hasImage = image != null,
			hasItems = items != null && items.isNotEmpty;

		if (!hasImage && !hasItems) {
			return SpacerHeights.h188;
		}

		if (hasImage) {
			return Padding(
				padding: const EdgeInsets.only(
					top: 50.0,
					left: 8,
					right: 8,
					bottom: 10
				),
				child: Image.asset(
					image,
					height: 108,
					fit: BoxFit.cover,
					alignment: Alignment.center
				),
			);
		}

		return SpacerHeights.h88;
	}
}
