import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/support/support_card_contact.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class SupportCard extends StatelessWidget {
	final String title;
	final String? subtitle;
	final List<SupportCardContact> supportCardContactList;

	const SupportCard({
		super.key,
		this.subtitle,
		required this.title,
		required this.supportCardContactList,
	});

	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
			child: Material(
				color: Colors.white,
				borderRadius: BorderRadius.circular(16),
				elevation: 3,
				child: Padding(
					padding: const EdgeInsets.all(16),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								title,
								maxLines: 2,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.bodyMEmphasis.copyWith(
									color: const Color(0xE6333333),
									height: 1,
								),
							),

							if (subtitle != null) ...[
								SpacerHeights.h4,

								Text(
									subtitle!,
									style: TextStyles.bodyMRegular.copyWith(
										color: const Color(0xFF333333),
										height: 1.25,
									),
								),
							],

							SpacerHeights.h16,

							Row(
								mainAxisAlignment: MainAxisAlignment.start,
								children: supportCardContactList.map((contact) {
									return Padding(
										padding: const EdgeInsets.only(right: 16),
										child: InkWell(
											borderRadius: BorderRadius.circular(100),
											onTap: contact.onTap,
											child: Container(
												width: 40,
												height: 40,
												alignment: Alignment.center,
												decoration: BoxDecoration(
													color: AppColors.primary,
													shape: BoxShape.circle,
												),
												child: contact.icon,
											),
										),
									);
								}).toList(),
							),
						],
					),
				),
			),
		);
	}
}
