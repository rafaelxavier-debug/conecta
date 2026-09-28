import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/session_user.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer_menu_item.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class MainDrawerArideContent extends StatelessWidget {
	final Function(HomeFragment)? onFragment;
	final VoidCallback onLogoutUser;
	final bool isClientCredential;
	final AppConfig appConfig;
	final SessionUser? sessionUser;

	const MainDrawerArideContent({
		super.key,
		required this.onLogoutUser,
		required this.appConfig,
		required this.isClientCredential,
		this.sessionUser,
		this.onFragment
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					mainAxisAlignment: MainAxisAlignment.end,
					children: [
						IconButton(
							icon: const Icon(
								Icons.close,
								color: AppColors.white
							),
							padding: const EdgeInsets.fromLTRB(0, 0, 16, 16),
							onPressed: () => Navigator.pop(context)
						)
					]
				),

				if (isClientCredential)
					_headerVisitor(context)
				else
					_headerArideClient(context),

				Expanded(
					child: ListView(
						padding: EdgeInsets.zero,
						children: [
							MainDrawerMenuItem(
								title: AppLocalizations.of(context)!.drawerHome,
								onTap: () => onFragment?.call(HomeFragment.start)
							),
							MainDrawerMenuItem(
								title: AppLocalizations.of(context)!.drawerBenefits,
								onTap: () => onFragment?.call(HomeFragment.benefits)
							),
							MainDrawerMenuItem(
								title: AppLocalizations.of(context)!.drawerSupport,
								onTap: () => onFragment?.call(HomeFragment.support),
								showDivider: true
							),
							MainDrawerMenuItem(
								title: AppLocalizations.of(context)!.homeAssistance24h,
								onTap: () => onFragment?.call(HomeFragment.assistance),
								showDivider: false
							),

							if (isClientCredential)
							Padding(
								padding: const EdgeInsets.only(
									top: 30,
									bottom: 16,
									left: 8,
									right: 8
								),
								child: MainAppButton(
									label: AppLocalizations.of(context)!.loginButtonEnter,
									onPressed: () => context.pushLogin(),
									textColor: appConfig.onPrimaryColor,
									borderRadius: appConfig.borderRadius,
									type: MainButtonType.smaller,
									backgroundColor: appConfig.primaryColor,
									width: double.infinity
								)
							)
						]
					)
				),

				if (!isClientCredential) 
				_footer(context)
			]
		);
	}

	Widget _headerVisitor(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(
				horizontal: 8,
				vertical: 16
			),
			child: SizedBox(
				width: double.infinity,
				child: Text(
					AppLocalizations.of(context)!.drawerHelloVisitor,
					style: TextStyles.bodyMRegular.copyWith(
						color: AppColors.primaryMedium,
						fontWeight: FontWeight.bold,
						fontSize: 16
					)
				)
			)
		);
	}

	Widget _headerArideClient(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.symmetric(
				horizontal: 8,
				vertical: 16
			),
			child: SizedBox(
				width: double.infinity,
				child: Text(
					AppLocalizations.of(context)!.drawerHelloClient,
					style: TextStyles.bodyMRegular.copyWith(
						color: AppColors.primaryMedium,
						fontWeight: FontWeight.bold,
						fontSize: 16
					)
				)
			)
		);
	}

	Widget _footer(BuildContext context) {
		return SizedBox(
			height: 80,
			child: GestureDetector(
				onTap: () {
					Navigator.pop(context);
					onLogoutUser();
				},
				child: Row(
					spacing: 10,
					children: [
						SpacerWidths.w8,

						const Icon(
							Icons.logout,
							color: Colors.white,
							size: 20
						),

						Text(
							AppLocalizations.of(context)!.drawerLogoutFromApp,
							style: TextStyles.bodyMMedium.copyWith(
								color: AppColors.white,
								fontSize: 16
							)
						)
					]
				)
			)
		);
	}
}
