import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class MainAppButton extends StatelessWidget {
	final String label;
	final VoidCallback onPressed;
	final Color backgroundColor, textColor;
	final double fontSize, borderRadius;
	final FontWeight fontWeight;
	final bool isLoading;
	final MainButtonType type;

	final double? width;
	final Color? borderColor, disabledBackgroundColor, disabledForegroundColor;

	const MainAppButton({
		super.key,
		required this.label,
		required this.onPressed,
		required this.textColor,
		required this.borderRadius,
		required this.type,
		this.backgroundColor = Colors.transparent,
		this.width = double.infinity,
		this.fontSize = 14,
		this.fontWeight = FontWeight.w600,
		this.isLoading = false,
		this.borderColor,
		this.disabledBackgroundColor,
		this.disabledForegroundColor
	});

	double get buttonHeight {
		if (type == MainButtonType.large) return 48;
		if (type == MainButtonType.small) return 30;
		if (type == MainButtonType.smaller) return 24;

		return 40;
	}
	double get buttonPaddingVertical {
		if (type == MainButtonType.large) return 13;
		if (type == MainButtonType.small) return 5;
		if (type == MainButtonType.smaller) return 3;

		return 10;
	}
	double get buttonPaddingHorizontal {
		if (type == MainButtonType.large) return 25;
		if (type == MainButtonType.smaller) return 4;

		return 40;
	}

	@override
	Widget build(BuildContext context) {
		return SizedBox(
			width: width,
			child: ElevatedButton(
			onPressed: isLoading ? null : onPressed,
			style: ElevatedButton.styleFrom(
				backgroundColor: backgroundColor,
				disabledBackgroundColor: disabledBackgroundColor ?? (isLoading ? backgroundColor : null),
				foregroundColor: textColor,
				disabledForegroundColor: disabledForegroundColor ?? (isLoading ? textColor : null),
				shape: RoundedRectangleBorder(
					borderRadius: BorderRadius.circular(borderRadius)
				),
				minimumSize: Size(0, buttonHeight),
				padding: EdgeInsets.symmetric(
					vertical: buttonPaddingVertical,
					horizontal: buttonPaddingHorizontal
				),
				elevation: 0,
				side: borderColor != null ? 
					BorderSide(color: borderColor!, width: 2) :
					null,
				tapTargetSize: MaterialTapTargetSize.shrinkWrap
			),
			child: isLoading ? 
				SizedBox(
					width: fontSize,
					height: fontSize,
					child: CircularProgressIndicator(
						valueColor: AlwaysStoppedAnimation<Color>(textColor),
						strokeWidth: 2
					)
				) : 
				Text(
					label,
					style: GoogleFonts.poppins(
						fontSize: fontSize,
						fontWeight: fontWeight,
						color: textColor
					)
				)
			)
		);
	}
}

enum MainButtonType { none, large, small, smaller }
