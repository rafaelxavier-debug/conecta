import 'package:flutter/material.dart';

import 'package:aride/domain/entities/support/support_card_contact.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SupportRowCard extends StatelessWidget {
	final String title;
	final String? subtitle;
	final VoidCallback onTap;
	final SupportCardContact? contact;

	const SupportRowCard({
		super.key,
		required this.title,
		required this.onTap,
		this.contact,
		this.subtitle
	});

	@override
	Widget build(BuildContext context) {
		return InkWell(
			borderRadius: BorderRadius.circular(100),
			onTap: onTap,
			child: Padding(
				padding: const EdgeInsets.symmetric(
					horizontal: 16,
					vertical: 8
				),
				child: Material(
					color: Colors.white,
					borderRadius: BorderRadius.circular(16),
					elevation: 3,
					child: Padding(
						padding: const EdgeInsets.all(16),
						child: Row(
							spacing: 10,
							crossAxisAlignment: CrossAxisAlignment.center,
							children: [
								Container(
									width: 40,
									height: 40,
									alignment: Alignment.center,
									decoration: BoxDecoration(
										color: AppColors.primary,
										shape: BoxShape.circle
									),
									child: contact?.icon ??
										Icon(
											Icons.phone,
											size: 20,
											color: AppColors.textButton
										)
								),

								Expanded(
									child: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												title,
												maxLines: 2,
												overflow: TextOverflow.ellipsis,
												style: TextStyles.title(
													color: AppColors.black
												)
											),

											if (subtitle != null) ...[
												SpacerHeights.h4,

												Text(
													subtitle!,
													style: TextStyles.bodySmall(
														color: AppColors.black
													)
												)
											]
										]
									)
								)
							]
						)
					)
				)
			)
		);
	}
}
