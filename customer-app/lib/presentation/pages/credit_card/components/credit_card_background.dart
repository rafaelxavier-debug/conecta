import 'package:flutter/material.dart';

class CreditCardBackground extends StatelessWidget {
	final String imagePath;
	final double height;
	final Widget? child;

	const CreditCardBackground({
		super.key,
		required this.imagePath,
		this.height = 180,
		this.child
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			width: double.infinity,
			height: height,
			decoration: BoxDecoration(
				borderRadius: BorderRadius.circular(10),
				image: DecorationImage(
					image: AssetImage(imagePath),
					fit: BoxFit.cover
				)
			),
			child: ClipRRect(
				borderRadius: BorderRadius.circular(20),
				child: Center(child: child)
			)
		);
	}
}
