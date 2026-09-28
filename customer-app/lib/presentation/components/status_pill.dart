import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

class StatusPill extends StatelessWidget {
	final String label;
	final Color background, foreground;

	const StatusPill({
		super.key,
		required this.label,
		required this.background,
		required this.foreground
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
			decoration: BoxDecoration(
				color: background,
				borderRadius: BorderRadius.circular(24)
			),
			child: Text(
				label.toUpperCase(),
				style: TextStyles.badge(color: foreground)
			)
		);
	}
}
