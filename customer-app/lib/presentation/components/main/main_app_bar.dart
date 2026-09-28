import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/components/icons/icon_notification.dart';
import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';

class MainAppBar extends StatefulWidget implements PreferredSizeWidget {
	final double height;
	final String? title;
	final Function? onBack;
	final bool showBackButton, showNotifications;

	const MainAppBar({
		super.key,
		this.height = 53,
		this.title,
		this.onBack,
		this.showBackButton = false,
		this.showNotifications = false
	});

	@override
	State<MainAppBar> createState() => _MainAppBarState();

	@override
	Size get preferredSize => Size.fromHeight(height);
}

class _MainAppBarState extends State<MainAppBar> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<NotificationsViewModel>.reactive(
			disposeViewModel: false,
			viewModelBuilder: () => getIt<NotificationsViewModel>(),
			onViewModelReady: (model) {
				model.loadNotifications();
			},
			builder: (context, model, child) {
				return AppBar(
					automaticallyImplyLeading: false,
					centerTitle: true,
					title: widget.title == null ?
						Image.asset(
							appConfig.logoPath,
							width: 120,
							height: widget.height * 0.9,
							fit: BoxFit.contain
						) :
						Text(
							widget.title!,
							style: TextStyles.pageTitle
						),
					leading: widget.showBackButton ? 
						IconButton(
							icon: const Icon(
								Icons.arrow_back,
								color: AppColors.white
							),
							onPressed: () { widget.onBack?.call(); }
						) :
						IconButton(
							icon: const Icon(
								Icons.menu,
								color: AppColors.white
							),
							onPressed: () {
								Scaffold.of(context).openDrawer();
							}
						),
					actions: [
						if (widget.showNotifications)
						IconNotification(
							unreadCount: model.unreadCount.value,
							onPressed: () {
								context.pushNotifications();
							}
						)
					]
				);
			}
		);
	}
}
