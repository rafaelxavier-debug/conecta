import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/theme/app_colors.dart';

extension BackgroundColorExtension on AppConfig {
	BoxDecoration getBackgroundDecoration() {
		if (backgroundTopColor == backgroundBottomColor) {
			return BoxDecoration(color: backgroundBottomColor);
		}

		return BoxDecoration(
			gradient: LinearGradient(
				begin: Alignment.topCenter,
				end: Alignment.bottomCenter,
				colors: [
					backgroundTopColor,
					backgroundBottomColor
				]
			)
		);
	}

	BoxDecoration getVehicleHeaderBackgroundDecoration() {
		if (backgroundTopColor == backgroundBottomColor) {
			return BoxDecoration(
				color: backgroundBottomColor,
				borderRadius: BorderRadius.only(
					bottomLeft: Radius.circular(64),
					bottomRight: Radius.circular(64),
				),
				boxShadow: [
					BoxShadow(
						color: AppColors.primary,
						offset: Offset(0, 6),
						blurRadius: 0
					)
				]
			);
		}

		return BoxDecoration(
			gradient: vehicleHeaderGradient,
			borderRadius: BorderRadius.only(
				bottomLeft: Radius.circular(64),
				bottomRight: Radius.circular(64)
			),
			boxShadow: [
				BoxShadow(
					color: AppColors.primary,
					offset: Offset(0, 6),
					blurRadius: 0
				)
			]
		);
	}
}
