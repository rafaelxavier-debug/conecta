import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class PolicyAccordion extends StatelessWidget {
	final String title, description;
	final bool expanded;
	final TextStyle titleStyle, descriptionStyle;
	final VoidCallback onTap;

	const PolicyAccordion({
		super.key,
		required this.title,
		required this.description,
		required this.expanded,
		required this.titleStyle,
		required this.descriptionStyle,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				GestureDetector(
					onTap: onTap,
					child: Container(
						padding: const EdgeInsets.symmetric(
							vertical: 20
						),
						child: Row(
							children: [
								const Icon(
									Icons.check,
									color: AppColors.alertGreen,
									size: 20
								),

								SpacerWidths.w12,

								Expanded(
									child: Text(
										title,
										style: titleStyle
									)
								),

								AnimatedRotation(
									turns: expanded ? 0.5 : 0,
									duration: const Duration(
										milliseconds: 200
									),
									child: const Icon(
										Icons.arrow_drop_down,
										color: AppColors.black
									)
								)
							]
						)
					)
				),

				Divider(
					height: 1,
					thickness: 1,
					color: AppColors.black
				),

				if (expanded) ...[
					SpacerHeights.h12,

					Align(
						alignment: Alignment.centerLeft,
						child: Text(
							description,
							style: descriptionStyle
						)
					),

					SpacerHeights.h12
				]
			]
		);
	}
}
