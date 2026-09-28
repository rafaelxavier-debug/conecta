import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class MarketplaceStyles {
	MarketplaceStyles._();

	static const double cardRadius = 16,
		sheetRadius = 24;

	static const LinearGradient bannerGradient = LinearGradient(
		begin: Alignment.topLeft,
		end: Alignment.bottomRight,
		colors: [AppColors.graphite, AppColors.ink]
	);

	static const List<BoxShadow> cardShadow = [
		BoxShadow(
			color: AppColors.shadowSoft,
			blurRadius: 12,
			offset: Offset(0, 4)
		)
	];
}
