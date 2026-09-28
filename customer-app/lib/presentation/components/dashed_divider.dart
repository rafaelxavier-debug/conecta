import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class DashedDivider extends StatelessWidget {
	final Color color;

	const DashedDivider({
		super.key,
		this.color = AppColors.lightGrayFill
	});

	@override
	Widget build(BuildContext context) {
		return CustomPaint(
			size: const Size(double.infinity, 1),
			painter: _DashPainter(color: color)
		);
	}
}

class _DashPainter extends CustomPainter {
	final Color color;

	const _DashPainter({ required this.color });

	@override
	void paint(Canvas canvas, Size size) {
		const double dash = 5, gap = 4;
		final Paint paint = Paint()
			..color = color
			..strokeWidth = 1;

		double x = 0;
		while (x < size.width) {
			canvas.drawLine(Offset(x, 0), Offset(x + dash, 0), paint);
			x += dash + gap;
		}
	}

	@override
	bool shouldRepaint(_DashPainter oldDelegate) =>
		oldDelegate.color != color;
}
