import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class SafeNetworkImage extends StatelessWidget {
	final String imageUrl;
	final double height, width;
	final BoxFit fit;
	final BorderRadius borderRadius;

	const SafeNetworkImage({
		super.key,
		required this.imageUrl,
		this.height = 80,
		this.width = 80,
		this.fit = BoxFit.contain,
		this.borderRadius = BorderRadius.zero
	});

	@override
	Widget build(BuildContext context) {
		return ClipRRect(
			borderRadius: borderRadius,
			child: CachedNetworkImage(
				imageUrl: imageUrl,
				height: height,
				width: width,
				fit: fit,
				errorWidget: (context, url, error) => Container(
					height: height,
					width: width,
					color: Colors.grey.shade200,
					child: Icon(
						Icons.image_not_supported_outlined,
						color: Colors.grey,
						size: height * 0.6
					)
				)
			)
		);
	}
}
