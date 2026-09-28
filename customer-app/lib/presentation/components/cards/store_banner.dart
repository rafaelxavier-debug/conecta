import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/components/marketplace_stripes.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class StoreBanner extends StatelessWidget {
	final String name;
	final double height;
	final Widget? topLeft;

	const StoreBanner({
		super.key,
		required this.name,
		this.height = 88,
		this.topLeft
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			height: height,
			width: double.infinity,
			decoration: const BoxDecoration(
				gradient: MarketplaceStyles.bannerGradient
			),
			child: Stack(
				children: [
					Positioned(
						right: 0,
						top: 0,
						bottom: 0,
						child: MarketplaceStripes(height: height)
					),

					Positioned(
						left: 16,
						bottom: 8,
						child: Text(
							name.toMonogram(),
							style: TextStyles.display(
								color: AppColors.yellow100,
								fontSize: height * 0.52
							)
						)
					),

					if (topLeft != null)
						Positioned(
							left: 16,
							top: 12,
							child: topLeft!
						)
				]
			)
		);
	}
}
