import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

class SelectorChip extends StatelessWidget {
	final String label;
	final bool selected;
	final VoidCallback onTap;
	final Color primaryColor, selectedColor;

	const SelectorChip({
		super.key,
		required this.label,
		required this.selected,
		required this.onTap,
		required this.primaryColor,
		required this.selectedColor
	});

	TextStyle get textStyle => TextStyles.bodySmall(
		color: selected ? 
			selectedColor : 
			primaryColor
	).copyWith(
		fontWeight: FontWeight.w600,
		fontSize: 16
	);

	double _getLineWidth() {
		final double textWidth = _calculateTextWidth(label, textStyle);

		return textWidth + 16;
	}

	double _calculateTextWidth(String text, TextStyle style) {
		final TextPainter textPainter = TextPainter(
			text: TextSpan(
				text: text,
				style: style
			),
			textDirection: TextDirection.ltr
		)..layout();

		return textPainter.width;
	}

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: Column(
				mainAxisSize: MainAxisSize.min,
				children: [
					Text(
						label,
						style: textStyle
					),

					if (selected)
					Padding(
						padding: const EdgeInsets.only(top: 4),
						child: Container(
							width: _getLineWidth(),
							height: 4,
							color: selectedColor
						)
					)
				]
			)
		);
	}
}
