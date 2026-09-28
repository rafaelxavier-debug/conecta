import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class IconButtonCustom extends StatelessWidget {
	final String text;
	final IconData? icon;
	final VoidCallback? onTap;

	const IconButtonCustom({
		super.key,
		required this.text,
		this.icon,
		this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return Material(
			color: Colors.transparent,
			child: InkWell(
				borderRadius: BorderRadius.circular(12),
				onTap: onTap,
				child: Padding(
					padding: const EdgeInsets.all(8.0),
					child: Column(
						mainAxisSize: MainAxisSize.min,
						children: [
							if (icon != null)
								Icon(icon, size: 32)
							else
								SpacerHeights.h32,

							SpacerHeights.h8,

							Text(
								text,
								textAlign: TextAlign.center,
								style: TextStyles.buttonTitle
							)
						]
					)
				)
			)
		);
	}
}
