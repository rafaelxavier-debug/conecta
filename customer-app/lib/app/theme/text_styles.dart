import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class TextStyles {
	// Figma
	static final TextStyle h2 = GoogleFonts.poppins(
		fontWeight: FontWeight.w600,
		fontSize: 24,
		height: 1.0,
		letterSpacing: 0.0,
		color: AppColors.white
	);

	static final TextStyle h4 = GoogleFonts.poppins(
		fontWeight: FontWeight.w700,
		fontSize: 20,
		height: 1.4,
		letterSpacing: 0.0,
		color: AppColors.black
	);

	static TextStyle bodyMRegular = GoogleFonts.poppins(
		fontWeight: FontWeight.w400,
		fontSize: 16,
		height: 1.4,
		letterSpacing: 0.0,
		color: AppColors.white
	);

	static TextStyle bodyMMedium = GoogleFonts.poppins(
		fontWeight: FontWeight.w500,
		fontSize: 16,
		height: 1.4,
		letterSpacing: 0.0,
		color: AppColors.white
	);

	static TextStyle bodyMEmphasis = GoogleFonts.poppins(
		fontWeight: FontWeight.w700,
		fontSize: 16,
		color: AppColors.black
	);

	static TextStyle bodySmall({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.white;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w500,
			fontSize: 12,
			height: 1.4,
			letterSpacing: 0.0,
			color: resolvedColor
		);
	}

	static TextStyle bodyLarge({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.white;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w500,
			fontSize: 18,
			height: 1.4,
			letterSpacing: 0.0,
			color: resolvedColor
		);
	}

	static TextStyle title({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.primary;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: 14,
			height: 1.4,
			letterSpacing: 0.0,
			color: resolvedColor
		);
	}

	static TextStyle subtitle({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.primary;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: 12,
			height: 1.4,
			letterSpacing: 0.0,
			color: resolvedColor
		);
	}

	static final TextStyle pageTitle = GoogleFonts.poppins(
		fontWeight: FontWeight.w400,
		fontSize: 14,
		height: 1.0,
		letterSpacing: 0,
		textBaseline: TextBaseline.alphabetic,
		color: AppColors.white
	);

	static final TextStyle discount = GoogleFonts.poppins(
		fontWeight: FontWeight.w700,
		fontSize: 36,
		height: 1.0,
		color: AppColors.yellow200
	);

	static final TextStyle navLabel = GoogleFonts.poppins(
		fontSize: 9,
		fontWeight: FontWeight.w600,
		height: 1.0,
		letterSpacing: 0,
		color: AppColors.navBarTitle
	);

	static final TextStyle bottomNavTextStyle = TextStyle(
		fontWeight: FontWeight.w300,
		height: 1.0,
		letterSpacing: 0,
		textBaseline: TextBaseline.alphabetic
	);

	static final TextStyle button = GoogleFonts.poppins(
		fontSize: 14,
		fontWeight: FontWeight.w600,
		color: AppColors.black,
		height: 1.0
	);

	static final TextStyle caption = GoogleFonts.poppins(
		fontSize: 12,
		fontWeight: FontWeight.w500,
		height: 1.4,
		letterSpacing: 0,
		color: AppColors.black
	);

	static TextStyle coverCaption = GoogleFonts.poppins(
		fontSize: 10,
		fontWeight: FontWeight.w300,
		color: AppColors.black,
	);
	static TextStyle display({ Color? color, double fontSize = 22 }) {
		final Color resolvedColor = color ?? AppColors.white;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: fontSize,
			height: 1.15,
			letterSpacing: -0.5,
			color: resolvedColor
		);
	}

	static TextStyle eyebrow({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.textSecondary;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w600,
			fontSize: 11,
			height: 1.0,
			letterSpacing: 1.6,
			color: resolvedColor
		);
	}

	static TextStyle cardHeading({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.black;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: 15,
			height: 1.3,
			color: resolvedColor
		);
	}

	static TextStyle meta({ Color? color }) {
		return bodySmall(color: color ?? AppColors.textSecondary);
	}

	static TextStyle badge({ Color? color }) {
		final Color resolvedColor = color ?? AppColors.black;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w600,
			fontSize: 10,
			height: 1.0,
			letterSpacing: 0.8,
			color: resolvedColor
		);
	}

	// Manual
	@Deprecated('Use Figma token instead')
	static final TextStyle subtitleOld = GoogleFonts.poppins(
		fontWeight: FontWeight.w500,
		fontSize: 16,
		fontStyle: FontStyle.normal,
		height: 1.4,
		letterSpacing: 0,
		color: AppColors.white,
		textBaseline: TextBaseline.alphabetic
	);

	@Deprecated('Use Figma token instead')
	static final TextStyle heading = GoogleFonts.poppins(
		fontWeight: FontWeight.w500,
		fontSize: 20,
		height: 1.0,
		letterSpacing: 0,
		color: AppColors.white
	);

	@Deprecated('Use Figma token instead')
	static TextStyle body({ Color? color, double fontSize = 12 }) {
		final Color resolvedColor = color ?? AppColors.primary;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w500,
			fontSize: fontSize,
			height: 1.4,
			letterSpacing: 0,
			color: resolvedColor
		);
	}

	@Deprecated('Use Figma token instead')
	static TextStyle bodyMedium({ Color? color, double fontSize = 12 }) {
		final Color resolvedColor = color ?? AppColors.primary;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w600,
			fontSize: fontSize,
			height: 1.0,
			letterSpacing: 0,
			color: resolvedColor
		);
	}

	@Deprecated('Use Figma token instead')
	static TextStyle bodyBold({Color? color, double fontSize = 12}) {
		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: fontSize,
			height: 1.0,
			letterSpacing: 0,
			color: color ?? AppColors.primary
		);
	}

	@Deprecated('Use Figma token instead')
	static TextStyle cardTitle(double fontSize) {
		return GoogleFonts.poppins(
			fontWeight: FontWeight.w700,
			fontSize: fontSize,
			color: AppColors.black
		);
	}

	@Deprecated('Use Figma token instead')
	static TextStyle slideTitle(Color color) {
		return GoogleFonts.poppins(
			fontWeight: FontWeight.w600,
			fontSize: 34,
			height: 1.4,
			letterSpacing: 0,
			color: color
		);
	}

	@Deprecated('Use Figma token instead')
	static TextStyle slideSubTitle(Color color) {
		return GoogleFonts.poppins(
			fontWeight: FontWeight.w600,
			fontSize: 24,
			height: 1.4,
			letterSpacing: 0,
			color: color
		);
	}

	@Deprecated('Use Figma token instead')
	static final TextStyle inputText = GoogleFonts.poppins(
		fontWeight: FontWeight.w500,
		fontSize: 12,
		color: AppColors.textDark
	);

	@Deprecated('Use Figma token instead')
	static final TextStyle inputError = GoogleFonts.poppins(
		fontWeight: FontWeight.w500,
		fontSize: 12,
		color: AppColors.alertRed
	);

	@Deprecated('Use Figma token instead')
	static final TextStyle buttonTitle = GoogleFonts.poppins(
		fontWeight: FontWeight.w300,
		fontSize: 11,
		color: AppColors.black
	);

	@Deprecated('Use Figma token instead')
	static TextStyle specificationsList({ Color? color}) {
		final Color resolvedColor = color ?? AppColors.black;

		return GoogleFonts.poppins(
			fontWeight: FontWeight.w400,
			fontSize: 12,
			color: resolvedColor
		);
	}

	@Deprecated('Use Figma token instead')
	static final TextStyle listItemText = GoogleFonts.poppins(
		fontWeight: FontWeight.w700,
		fontStyle: FontStyle.normal,
		fontSize: 16,
		height: 1.4,
		letterSpacing: 0,
		color: AppColors.white
	);

	@Deprecated('Use Figma token instead')
	static final TextStyle appBarBadge = GoogleFonts.poppins(
		fontWeight: FontWeight.w600,
		fontSize: 12,
		height: 1.0,
		color: AppColors.white
	);

	@Deprecated('Use Figma token instead')
	static final  TextStyle serviceItemTitle = GoogleFonts.poppins(
		fontWeight: FontWeight.w600,
		fontSize: 12,
		height: 1.1,
		letterSpacing: -0.43,
		color: AppColors.black
	);

	@Deprecated('Use Figma token instead')
	static final  TextStyle benefitItemTitle = GoogleFonts.poppins(
		fontWeight: FontWeight.w700,
		fontSize: 12,
		height: 1.0,
		letterSpacing: 0,
		color: AppColors.black
	);
}
