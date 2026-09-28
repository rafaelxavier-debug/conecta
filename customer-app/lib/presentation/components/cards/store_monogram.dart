import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class StoreMonogram extends StatelessWidget {
	final String name;
	final double size;

	const StoreMonogram({
		super.key,
		required this.name,
		this.size = 40
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: size,
			height: size,
			decoration: BoxDecoration(
				gradient: MarketplaceStyles.bannerGradient,
				borderRadius: BorderRadius.circular(size * 0.3)
			),
			alignment: Alignment.center,
			child: Text(
				name.toMonogram(),
				style: TextStyles.display(
					color: AppColors.yellow100,
					fontSize: size * 0.45
				)
			)
		);
	}
}
