import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

class SectionTitle extends StatelessWidget {
	final String title;
	final VoidCallback? onTap;

	const SectionTitle({
		super.key,
		required this.title,
		this.onTap,
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: EdgeInsetsGeometry.fromLTRB(24, 0, 24, 0),
			child: GestureDetector(
						  onTap: onTap,
						  child: Row(
							children: [
								Text(
									title,
									style: TextStyles.bodyBold(
										color: AppColors.navBarTitle
									)
								),
						  
								SpacerWidths.w10,
						  
								Icon(
									Icons.arrow_forward_ios,
									size: 14,
									color: AppColors.black
								)
							]
						  ),
						)
		);
	}
}
