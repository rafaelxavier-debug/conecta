import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:aride/presentation/theme/app_colors.dart';

@Deprecated('Use TextStyles instead')
class AppTextStyles {
	AppTextStyles._();

	static TextStyle get pageTitle => _base(
		fontSize: 24,
		fontWeight: FontWeight.w700,
		color: Colors.white
	);

	static TextStyle get hint => _base(
		fontSize: 12,
		fontWeight: FontWeight.w500,
		color: AppColors.textDark.withValues(alpha: 0.6)
	);

	static TextStyle get cardTitle => _base(
		fontSize: 12,
		fontWeight: FontWeight.w600,
		color: Colors.black
	);

	static TextStyle get button => _base(
		fontSize: 14,
		fontWeight: FontWeight.w600,
		color: AppColors.textDark
	);

	static TextStyle loginLink(Color color) => _base(
		fontSize: 16,
		fontWeight: FontWeight.w700,
		color: color
	);

	static TextStyle _base({
		required double fontSize,
		required FontWeight fontWeight,
		Color? color
	}) {
		return GoogleFonts.poppins(
			fontSize: fontSize,
			fontWeight: fontWeight,
			color: color
		);
	}
}
