import 'package:flutter/material.dart';

class OvalContainer extends StatelessWidget {
	final double width, height, borderRadius;
	final Color color;
	final Widget? child;

	const OvalContainer({
		super.key,
		required this.width,
		required this.height,
		this.borderRadius = 100,
		this.color = Colors.blue,
		this.child
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: width,
			height: height,
			decoration: BoxDecoration(
				color: color,
				borderRadius: BorderRadius.circular(borderRadius)
			),
			alignment: Alignment.center,
			child: child
		);
	}
}
