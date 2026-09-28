import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/session_user.dart';

import 'package:aride/presentation/components/main/drawer/main_drawer_aride_content.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer_motochefe_content.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class MainDrawer extends StatelessWidget {
	final Function(HomeFragment)? onFragment;
	final VoidCallback onLogoutUser;
	final bool isClientCredential;
	final AppConfig appConfig;
	final SessionUser? sessionUser;

	const MainDrawer({
		super.key,
		required this.onLogoutUser,
		required this.appConfig,
		required this.isClientCredential,
		this.sessionUser,
		this.onFragment
	});

	@override
	Widget build(BuildContext context) {
		return Drawer(
			backgroundColor: AppColors.backgroundDrawer,
			shape: const RoundedRectangleBorder(
				borderRadius: BorderRadius.only(
					topRight: Radius.circular(16),
					bottomRight: Radius.circular(16)
				)
			),
			child: SafeArea(
				child: ConfigBasedLayout(
					appConfig: appConfig,
					aride: MainDrawerArideContent(
						onLogoutUser: onLogoutUser,
						appConfig: appConfig,
						isClientCredential: isClientCredential,
						sessionUser: sessionUser,
						onFragment: onFragment
					),
					motochefe: MainDrawerMotochefeContent(
						onLogoutUser: onLogoutUser,
						appConfig: appConfig,
						isClientCredential: isClientCredential,
						sessionUser: sessionUser,
						onFragment: onFragment
					)
				)
			)
		);
	}
}
