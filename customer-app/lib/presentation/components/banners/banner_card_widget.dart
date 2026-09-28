import 'package:aride/presentation/theme/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:aride/domain/entities/marketing/marketing_banner.dart';

class BannerCardWidget extends StatelessWidget {
	final MarketingBanner banner;
	final VoidCallback? onTap;

	const BannerCardWidget({super.key, required this.banner, this.onTap});

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: CachedNetworkImage(
				imageUrl: banner.imageUrl,
				fit: BoxFit.cover,
				width: double.infinity,
				height: double.infinity,
				placeholder: (context, url) => Skeletonizer(
					enabled: true,
					child: Bone(
						width: double.infinity,
						height: double.infinity,
						borderRadius: BorderRadius.zero,
					),
				),
				errorWidget: (context, url, error) => _buildFallback(),
			),
		);
	}

	Widget _buildFallback() {
		return Container(
			color: AppColors.black,
			child: const Center(
				child: Icon(
					Icons.image_not_supported_outlined,
					color: Colors.grey,
					size: 32,
				),
			),
		);
	}
}
