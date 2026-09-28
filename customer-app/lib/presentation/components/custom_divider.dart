import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class CustomDivider extends StatelessWidget {
	final double thickness;
	final Color? color;
	final Axis direction;
	final EdgeInsetsGeometry margin;

	const CustomDivider({
		super.key,
		this.thickness = 1.0,
		this.color,
		this.direction = Axis.horizontal,
		this.margin = EdgeInsets.zero
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			margin: margin,
			width: direction == Axis.vertical ? thickness : double.infinity,
			height: direction == Axis.horizontal ? thickness : double.infinity,
			color: color ?? AppColors.divider
		);
	}
}
