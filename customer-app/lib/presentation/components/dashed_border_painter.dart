import 'package:flutter/material.dart';

class DashedBorderPainter extends CustomPainter {
	final Color color;
	final double borderRadius, dashWidth, dashSpace, strokeWidth;

	const DashedBorderPainter({
		required this.color,
		required this.borderRadius,
		this.dashWidth = 6,
		this.dashSpace = 4,
		this.strokeWidth = 1.5
	});

	@override
	void paint(Canvas canvas, Size size) {
		final Paint paint = Paint()
			..color = color
			..strokeWidth = strokeWidth
			..style = PaintingStyle.stroke;

		final RRect rrect = RRect.fromRectAndRadius(
			Rect.fromLTWH(0, 0, size.width, size.height),
			Radius.circular(borderRadius)
		);

		final Path path = Path()..addRRect(rrect);

		for (final metric in path.computeMetrics()) {
			double distance = 0;

			while (distance < metric.length) {
				canvas.drawPath(
					metric.extractPath(distance, distance + dashWidth),
					paint
				);
				distance += dashWidth + dashSpace;
			}
		}
	}

	@override
	bool shouldRepaint(DashedBorderPainter oldDelegate) =>
		oldDelegate.color != color ||
		oldDelegate.borderRadius != borderRadius ||
		oldDelegate.dashWidth != dashWidth ||
		oldDelegate.dashSpace != dashSpace ||
		oldDelegate.strokeWidth != strokeWidth;
}
