import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/presentation/pages/home/home_viewmodel.dart';
import 'package:aride/presentation/models/home_definition.dart';
import 'package:aride/presentation/builders/home_definition_builder.dart';
import 'package:aride/presentation/builders/home_navbar_items_builder.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_bottom_nav_bar.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/enums/home_fragment.dart';

class HomePage extends StatefulWidget {
	final HomeFragment? fragment;

	const HomePage({
		super.key,
		this.fragment
	});

	@override
	State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
	late final AppConfig appConfig;
	late final HomeDefinition homeDefinition;

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	String? _getAppBarTitle(HomeFragment frag, AppLocalizations l10n) {
		return homeDefinition.titles[frag]?.call(l10n);
	}

	Widget _getHomeFragment(HomeFragment frag, HomeViewModel model) {
		final Function(BuildContext, HomeViewModel)? builder = 
			homeDefinition.builders[frag];
		if (builder != null) return builder(context, model);

		final Function(BuildContext, HomeViewModel)? fallback =
			homeDefinition.builders[homeDefinition.initialFragment];

		return fallback != null ? 
			fallback(context, model) : 
			const SizedBox.shrink();
	}

	bool _shouldShowBackButton(HomeFragment fragment) {
		return fragment != HomeFragment.start;
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<HomeViewModel>.reactive(
			viewModelBuilder: () => HomeViewModel(),
			onViewModelReady: (model) {
				homeDefinition = HomeDefinitionBuilder.build(
					appConfig: appConfig
				);

				model
					..setFragment(widget.fragment ?? HomeFragment.start)
					..loadSession()
					..logoutState.onChange.listen(
						(state) {
							if (state.neu.isSuccess && context.mounted) {
								context.pushReplacementLogin();
							}

							if (state.neu.isError && context.mounted) {
								context.showAppToast(
									AppLocalizations.of(context)!.drawerErrorLogout,
									ToastConfig(
										backgroundColor: AppColors.primary,
										textColor: AppColors.black
									)
								);
							}
						}
					)
					..contractsNavState.onChange.listen(
						(state) {
							if (!state.neu.isSuccess && !state.neu.isError) return;
							if (!context.mounted) return;

							context.handleAction(
								state: state.neu,
								appConfig: appConfig,
								onSuccess: () => model
									..setSelectedVehicle(state.neu.data!)
									..setFragment(HomeFragment.myContractsVehicle)
							);

							model.clearContractsNavState();
						}
					);
			},
			builder: (context, model, child) {
				return Stack(
					children: [
						Scaffold(
							floatingActionButtonLocation: homeDefinition.showFloatingBottomAppBar ? 
								FloatingActionButtonLocation.centerDocked : 
								null,
							floatingActionButton:
								homeDefinition.showFloatingBottomAppBar ? SizedBox(
									width: 64,
									height: 64,
									child: FloatingActionButton(
										onPressed: () {
											context.pushChatbotWebView();
										},
										elevation: 10,
										backgroundColor: appConfig.primaryColor,
										shape: const CircleBorder(),
										child: Center(
											child: SvgPicture.asset(
												'assets/aride/floating_button_icon.svg',
												width: 18,
												height: 18,
												colorFilter: const ColorFilter.mode(
													Colors.white,
													BlendMode.srcIn
												)
											)
										)
									)
								) : null,
							appBar: MainAppBar(
								title: _getAppBarTitle(
									model.homeFragment.value,
									l10n
								),
								showBackButton: _shouldShowBackButton(
									model.homeFragment.value
								),
								showNotifications: true,
								onBack: () {
									model.goBack();
								}
							),
							body: _getHomeFragment(
								model.homeFragment.value,
								model
							),
							drawer: MainDrawer(
								onFragment: (fragment) {
									if (fragment == HomeFragment.myContracts) {
										model.navigateToMyContracts();

										return;
									}

									model.setFragment(fragment);
								},
								onLogoutUser: () => model.logout(),
								isClientCredential: model.isClientCredential,
								appConfig: appConfig,
								sessionUser: model.sessionUser
							),
							bottomNavigationBar: MainBottomNavBar(
								appConfig: appConfig,
								currentContentState: model.homeFragment.value,
								height: appConfig is ArideConfig ? 53 : 83,
								items: HomeNavBarItemsBuilder.build(
									appConfig: appConfig,
									model: model,
									l10n: l10n
								)
							)
						),

						if (model.isBusy)
						Container(
							width: double.infinity,
							height: double.infinity,
							color: Colors.black.withValues(alpha: .4),
							alignment: Alignment.center,
							child: CircularProgressIndicator(
								strokeWidth: 3,
								color: AppColors.primary
							)
						)
					]
				);
			},
		);
	}
}
