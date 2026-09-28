import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class MainDrawerMenuItem extends StatelessWidget {
	final String title;
	final VoidCallback onTap;
	final bool showDivider;

	const MainDrawerMenuItem({
		super.key,
		required this.title,
		required this.onTap,
		this.showDivider = true
	});

	@override
	Widget build(BuildContext context) {
		return InkWell(
			onTap: () {
				Navigator.pop(context);
				onTap();
			},
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.symmetric(
					horizontal: 8,
					vertical: 10.5
				),
				decoration: BoxDecoration(
					border: Border(
						bottom: BorderSide(
							color: showDivider ? 
								AppColors.dividerDrawer : 
								AppColors.backgroundDrawer
						)
					)
				),
				child: Text(
					title,
					style: TextStyles.subtitleOld
				)
			)
		);
	}
}
