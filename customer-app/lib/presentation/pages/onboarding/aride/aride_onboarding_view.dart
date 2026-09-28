import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/string_extension.dart';

class ArideOnboardingView extends StatelessWidget {
	final String? title, subTitle;
	final Color textColor;

	const ArideOnboardingView({
		super.key, 
		this.title,
		this.subTitle,
		required this.textColor
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			mainAxisAlignment: MainAxisAlignment.center,
			children: [
				if (title != null)
				Padding(
					padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
						title.orEmpty(),
						style: TextStyles.slideTitle(textColor),
						textAlign: TextAlign.center
					)
				),

				if (subTitle != null)
				Padding(
					padding: const EdgeInsets.symmetric(horizontal: 24),
						child: Text(
						subTitle.orEmpty(),
						style: TextStyles.slideSubTitle(textColor),
						textAlign: TextAlign.center
					)
				)
			]
		);
	}
}
