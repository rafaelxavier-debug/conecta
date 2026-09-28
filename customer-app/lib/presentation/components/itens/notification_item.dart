import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/domain/entities/notification_data.dart';

import 'package:aride/app/service/navigation_service.dart';
import 'package:aride/app/theme/text_styles.dart';

class NotificationItem extends StatelessWidget {
	const NotificationItem({
		super.key,
		required this.notification,
		this.onTap,
		this.onMarkAsRead
	});

	final NotificationData notification;
	final VoidCallback? onTap;
	final Future<void> Function(String notificationId)? onMarkAsRead;

	@override
	Widget build(BuildContext context) {
		final Color backgroundColor = notification.readed ? 
			Colors.white : 
			AppColors.notificationBackgroundColor;

		return Material(
			color: backgroundColor,
			child: InkWell(
				onTap: onTap ?? _handleNotificationTap,
				child: Padding(
					padding: const EdgeInsets.all(12),
					child: IntrinsicHeight(
						child: Row(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Column(
									mainAxisAlignment: MainAxisAlignment.center,
									children: [
										_buildImage()
									]
								),

								SpacerWidths.w16,

								Expanded(
									child: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												notification.title,
												style: TextStyles.title(
													color: AppColors.black
												)
											),

											SpacerHeights.h8,

												Text(
												notification.subtitle,
												style: TextStyles.bodySmall(
													color: AppColors.black
												)
											)
										]
									)
								),

								SpacerWidths.w8,

								Column(
									crossAxisAlignment: CrossAxisAlignment.center,
									mainAxisAlignment: MainAxisAlignment.start,
									children: [
										Text(
											notification.date,
											style: TextStyles.caption
										),
										Text(
											notification.time,
											style: TextStyles.caption,
											textAlign: TextAlign.center
										)
									]
								)
							]
						)
					)
				)
			)
		);
	}

	Future<void> _handleNotificationTap() async {
		if (onMarkAsRead != null) {
			await onMarkAsRead!(notification.id);
		}

		await NavigationService.navigateFromNotificationData(
			notification.route,
			notification.action,
			notification.routeParams
		);
	}

	Widget _buildImage() {
		if (notification.imageUrl != null && notification.imageUrl!.isNotEmpty) {
			return CachedNetworkImage(
				imageUrl: notification.imageUrl!,
				width: 57,
				height: 57,
				fit: BoxFit.contain,
				placeholder: (context, url) => const SizedBox(
					width: 57,
					height: 57,
					child: Center(
						child: CircularProgressIndicator(strokeWidth: 2)
					)
				),
				errorWidget: (context, url, error) => _buildLocalImage()
			);
		}

		return _buildLocalImage();
	}

	Widget _buildLocalImage() {
		return Image.asset(
			notification.imageAsset,
			width: 57,
			height: 57,
			fit: BoxFit.contain
		);
	}
}
