import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class EquipmentItem extends StatelessWidget {
	final String title, imageUrl;
	final double titleFontSize, imageHeight, imageWitdh;
	final VoidCallback? onTap;

	const EquipmentItem({
		super.key,
		required this.title,
		required this.imageUrl,
		required this.titleFontSize,
		this.imageHeight = 150,
		this.imageWitdh = 150,
		this.onTap,
	});

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: Column(
				children: [
					Card(
						color: Colors.white,
						elevation: 4,
						shape: RoundedRectangleBorder(
							borderRadius: BorderRadius.circular(16)
						),
						child: Padding(
							padding: const EdgeInsets.all(10),
							child: ClipRRect(
								child: CachedNetworkImage(
									imageUrl: imageUrl,
									placeholder: (context, url) => const Center(
										child: SizedBox(
											width: 32,
											height: 32,
											child: CircularProgressIndicator(strokeWidth: 2),
										),
									),
									errorWidget: (context, url, error) => const Icon(
										Icons.error,
										size: 40
									),
									fit: BoxFit.contain,
									height: imageHeight,
									width: imageWitdh
								)
							)
						)
					),

					SpacerHeights.h8,

					Text(
						title,
						textAlign: TextAlign.center,
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
						style: TextStyles.cardTitle(titleFontSize)
					)
				]
			)
		);
	}
}
