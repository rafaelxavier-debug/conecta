import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PaymentsSkeletonPage extends StatelessWidget {
	const PaymentsSkeletonPage({ super.key });

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Skeletonizer.zone(
					effect: ShimmerEffect(
						baseColor: Colors.grey.shade300,
						highlightColor: Colors.grey.shade100,
						duration: const Duration(milliseconds: 1200),
					),
					child: _content(),
				),
			),
		);
	}

	Widget _content() {
		return SingleChildScrollView(
			physics: const ClampingScrollPhysics(),
			child: Padding(
				padding: const EdgeInsets.all(24),
				child: LayoutBuilder(
					builder: (context, constraints) {
						final w = constraints.maxWidth;

						return Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								skeletonBox(w * .78, 10),
								
								SpacerHeights.h10,

								skeletonBox(w * .18, 10),
							
								SpacerHeights.h10,
								
								skeletonBox(w * .48, 10),
								
								SpacerHeights.h10,

								skeletonBox(w * .42, 10),

								SpacerHeights.h16,

								const Divider(height: 1),

								SpacerHeights.h16,

								Row(
									children: [
										skeletonBox(w * .55, 10),
										const Spacer(),
										Column(
											crossAxisAlignment: CrossAxisAlignment.end,
											children: [
												skeletonBox(w * .18, 10),
												
												SpacerHeights.h10,

												skeletonBox(w * .18, 10),
											],
										),
									],
								),

								SpacerHeights.h22,

								Align(alignment: Alignment.center, child: skeletonBox(w * .40, 10)),
								
								SpacerHeights.h12,

								Align(alignment: Alignment.center, child: skeletonBox(w * .52, 10)),
																SpacerHeights.h16,
								Align(alignment: Alignment.center, child: skeletonBox(w * .42, 44, r: 16)),

								SpacerHeights.h24,

								skeletonBox(w, 92, r: 20),
								
								SpacerHeights.h16,
								
								skeletonBox(w, 92, r: 20),

								SpacerHeights.h16,

								Align(alignment: Alignment.center, child: skeletonBox(w * .88, 14, r: 10)),
							],
						);
					},
				),
			),
		);
	}

	Widget skeletonBox(double width, double height, {double r = 12}) {
		return Bone(
			width: width,
			height: height,
			borderRadius: BorderRadius.circular(r),
		);
	}
}
