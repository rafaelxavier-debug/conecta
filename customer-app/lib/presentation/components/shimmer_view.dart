import 'package:flutter/material.dart';

import 'package:skeletonizer/skeletonizer.dart';

class ShimmerView extends StatelessWidget {
	final double? height, width;

	const ShimmerView({
		super.key,
		this.height,
		this.width
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(
				horizontal: 16,
				vertical: 8
			),
			child: Bone(
				width: width ?? double.infinity,
				height: height ?? 40,
				borderRadius: BorderRadius.circular(12)
			)
		);
	}
}
