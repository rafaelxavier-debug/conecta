import 'package:flutter/material.dart';

import 'package:aride/presentation/theme/app_colors.dart';

class IconNotification extends StatelessWidget {
	final int unreadCount;
	final VoidCallback onPressed;

	const IconNotification({
		super.key,
		required this.unreadCount,
		required this.onPressed
	});

	@override
	Widget build(BuildContext context) {
		final String badgeText = unreadCount > 9 ? '9+' : '$unreadCount';
		final double badgeSize = badgeText.length > 1 ? 20 : 16;

		return Stack(
			clipBehavior: Clip.none,
			children: [
				IconButton(
					onPressed: onPressed,
					icon: const Icon(
						Icons.notifications_outlined,
						color: Colors.white
					)
				),

				if (unreadCount > 0)
				Positioned(
					right: 10,
					top: 10,
					child: Container(
						width: badgeSize,
						height: badgeSize,
						decoration: const BoxDecoration(
							color: AppColors.notificationBadge,
							shape: BoxShape.circle
						),
						alignment: Alignment.center,
						child: Text(
							badgeText,
							style: const TextStyle(
								color: Colors.white,
								fontSize: 10,
								fontWeight: FontWeight.w600
							)
						)
					)
				)
			]
		);
	}
}
