import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class MarketplaceStripes extends StatelessWidget {
	final double height, opacity;

	const MarketplaceStripes({
		super.key,
		required this.height,
		this.opacity = 1
	});

	@override
	Widget build(BuildContext context) {
		return IgnorePointer(
			child: CustomPaint(
				size: Size(height * 1.4, height),
				painter: _StripePainter(opacity: opacity)
			)
		);
	}
}

class _StripePainter extends CustomPainter {
	final double opacity;

	const _StripePainter({ required this.opacity });

	@override
	void paint(Canvas canvas, Size size) {
		final double slant = size.width * 0.42;
		final Paint bold = Paint()
			..color = AppColors.yellow100.withValues(alpha: opacity);
		final Paint faint = Paint()
			..color = AppColors.yellow100.withValues(alpha: opacity * 0.35);

		Path bar(double left, double width) => Path()
			..moveTo(left + slant, 0)
			..lineTo(left + slant + width, 0)
			..lineTo(left + width, size.height)
			..lineTo(left, size.height)
			..close();

		canvas
			..drawPath(bar(size.width * 0.52, size.width * 0.16), bold)
			..drawPath(bar(size.width * 0.78, size.width * 0.10), faint);
	}

	@override
	bool shouldRepaint(_StripePainter oldDelegate) =>
		oldDelegate.opacity != opacity;
}
