import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/session_user.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/drawer/main_drawer_menu_item.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/enums/home_fragment.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class MainDrawerMotochefeContent extends StatelessWidget {
	final Function(HomeFragment)? onFragment;
	final VoidCallback onLogoutUser;
	final bool isClientCredential;
	final AppConfig appConfig;
	final SessionUser? sessionUser;

	const MainDrawerMotochefeContent({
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
				_header(context),

				if (isClientCredential) _headerVisitor(context),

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

							_motochefeItems(context),

							if (!isClientCredential)
							MainDrawerMenuItem(
								title: AppLocalizations.of(context)!.drawerSupport,
								onTap: () => onFragment?.call(HomeFragment.support),
								showDivider: false
							)
						]
					)
				),

				if (!isClientCredential)
				_footer(context)
			]
		);
	}

	Widget _header(BuildContext context) {
		return Column(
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

				_clientOrVisitor(context)
			]
		);
	}

	Widget _clientOrVisitor(BuildContext context) {
		return isClientCredential ? Column(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				Text(
					AppLocalizations.of(context)!.drawerLoginToSeeContracts,
					textAlign: TextAlign.center,
					style: TextStyles.bodySmall().copyWith(
						color: AppColors.white,
						fontSize: 12,
						fontWeight: FontWeight.w500
					)
				),
				
				Padding(
					padding: const EdgeInsets.all(8),
					child: MainAppButton(
						label:  AppLocalizations.of(context)!.drawerButtonEnterOrRegister,
						onPressed: () => context.pushLogin(),
						textColor: appConfig.onPrimaryColor,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.smaller,
						backgroundColor: appConfig.primaryColor,
						width: double.infinity
					)
				),
				
				const Divider(
					color: AppColors.white,
					height: 1,
					thickness: 1
				)
			],
		) : Padding(
			padding: const EdgeInsets.fromLTRB(8, 24, 20, 24),
			child: Row(
				children: [
					CircleAvatar(
						radius: 20,
						backgroundColor: Colors.grey[700],
						child: Text(
							sessionUser?.initial ?? 'C',
							style: TextStyle(
								color: AppColors.primary,
								fontWeight: FontWeight.bold
							)
						)
					),

					SpacerWidths.w16,

					Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								sessionUser?.givenName ??
									AppLocalizations.of(context)!.drawerClient,
								style: TextStyles.cardTitle(16).copyWith(
									color: AppColors.primary
								)
							),

							Text(
								AppLocalizations.of(context)!.drawerMyProfile,
								style: TextStyles.specificationsList(
									color: AppColors.white
								)
							)
						]
					)
				]
			)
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

	Widget _motochefeItems(BuildContext context) {
		return SizedBox(
			width: double.infinity,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					//TODO - REMOVIDO DA VERSAO POR ENQUANTO
					// MainDrawerMenuItem(
					// 	title: AppLocalizations.of(context)!.drawerAridePark,
					// 	onTap: () => context.pushAridePark()
					// ),

					MainDrawerMenuItem(
						title: AppLocalizations.of(context)!.drawerModels,
						onTap: () {
							context.pushEquipmentModels(
								nearbyStoreCallback: () => onFragment?.call(HomeFragment.stores)
							);
						}
					),

					MainDrawerMenuItem(
						title: AppLocalizations.of(context)!.drawerStores,
						onTap: () => onFragment?.call(HomeFragment.stores)
					),

					if (!isClientCredential) ...[
						MainDrawerMenuItem(
							title: AppLocalizations.of(context)!.drawerMyContracts,
							onTap: () => onFragment?.call(HomeFragment.myContracts)
						),

						MainDrawerMenuItem(
							title: AppLocalizations.of(context)!.drawerRegisterVehicle,
							onTap: () {
								if (sessionUser != null) {
									context.pushRegisterVehicle();

									return;
								}
								context.pushLogin();
							}
						),

						MainDrawerMenuItem(
							title: AppLocalizations.of(context)!.homeServicesSchedule,
							onTap: () => onFragment?.call(HomeFragment.scheduleService)
						)
					]
				]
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
