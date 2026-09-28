import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/app_text_styles.dart';

class AppTheme {
	AppTheme._();

	static ThemeData build() {
		final ThemeData base = ThemeData(
			useMaterial3: true,
			colorScheme: ColorScheme.fromSeed(
				seedColor: AppColors.primary,
				primary: AppColors.primary
			)
		);

		final TextTheme poppinsTextTheme = GoogleFonts.poppinsTextTheme(
			base.textTheme
		);

		return base.copyWith(
			textTheme: poppinsTextTheme,
			primaryTextTheme: poppinsTextTheme,
			scaffoldBackgroundColor: Colors.white,
			appBarTheme: AppBarTheme(
				backgroundColor: AppColors.header,
				surfaceTintColor: Colors.transparent,
				elevation: 0,
			),
			elevatedButtonTheme: ElevatedButtonThemeData(
				style: ElevatedButton.styleFrom(
					backgroundColor: AppColors.primary,
					foregroundColor: AppColors.textButton,
					textStyle: AppTextStyles.button,
					shape: const StadiumBorder(),
					minimumSize: const Size.fromHeight(52)
				)
			),
			inputDecorationTheme: InputDecorationTheme(
				filled: true,
				fillColor: AppColors.inputFill,
				hintStyle: AppTextStyles.hint,
				contentPadding: const EdgeInsets.symmetric(
					horizontal: 24,
					vertical: 16
				),
				border: OutlineInputBorder(
					borderRadius: BorderRadius.circular(26),
					borderSide: const BorderSide(color: AppColors.inputBorder)
				),
				enabledBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(26),
					borderSide: const BorderSide(color: AppColors.inputBorder)
				),
				focusedBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(26),
					borderSide: BorderSide(color: AppColors.primary, width: 2)
				),
				errorBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(26),
					borderSide: BorderSide(color: base.colorScheme.error)
				),
				focusedErrorBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(26),
					borderSide: BorderSide(color: base.colorScheme.error, width: 2)
				)
			),
			progressIndicatorTheme: ProgressIndicatorThemeData(
				color: AppColors.primary,
				linearTrackColor: AppColors.border
			)
		);
	}
}
