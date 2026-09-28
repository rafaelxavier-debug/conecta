import 'package:flutter/material.dart';

class MotochefeColors {
	MotochefeColors._();

	static const Color primary = Color(0xFFF3C401);
	static const Color primary100 = Color(0xFFFFFCE4);
	static const Color primary300 = Color(0xFFFFE97C);
	static const Color primary800 = Color(0xFFB48E00);

	static const Color backgroundTop = Color(0xFF4D4D4D);
	static const Color backgroundBottom = Color(0xFF0D0D0D);
	static const Color backgroundOnboarding = Color(0xFF1A1A1A);
	static const Color backgroundDrawer = Color(0xFF202020);

	static const Color dividerDrawer = Color(0xFF3D3D3D);
	static const Color colorIconNavbar = Color(0xFF000000);

	static const Color textButton = Color(0xFF333333);

	static const Color installmentPaid = Color(0xFF000000);
	static const Color installmentPaidBackground = Color(0xFFFFFFFF);
	static const Color installmentPending = Color(0xFF000000);
	static const Color installmentPendingBackground = Color(0xFFFFFFFF);
	static const Color installmentOverdue = Color(0xFF000000);
	static const Color installmentOverdueBackground = Color(0xFFFFFFFF);
	static const Color installmentOverdueBorderColor = Color(0xFFF45757);
	static const Color installmentPendingBorderColor = Color(0xFFF3C401);
	static const Color installmentPaidBorderColor = Color(0xFF25A74B);

	static const Color yellow200 = Color(0xFFDAB001);
	static const Color tabSelected = Color.fromARGB(255, 207, 171, 25);

	static const LinearGradient onboardingGradient = LinearGradient(
		colors: [backgroundTop, backgroundBottom],
		begin: Alignment.topCenter,
		end: Alignment.bottomCenter
	);
	static const LinearGradient vehicleHeaderGradient = LinearGradient(
		begin: Alignment.topCenter,
		end: Alignment.bottomCenter,
		colors: [
			Color(0xFF000000),
			Color(0xFF333333),
			Color(0xFF555555)
		],
		stops: [
			0.2364,
			0.5388,
			0.9998
		]
	);
}
