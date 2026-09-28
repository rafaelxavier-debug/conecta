import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_slide1.dart';
import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_slide2.dart';
import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_slide3.dart';
import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_slide4.dart';
import 'package:aride/presentation/pages/onboarding/aride/aride_onboarding_slide5.dart';
import 'package:aride/presentation/pages/onboarding/onboarding_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/enums/home_fragment.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/utils/launch_utils.dart';
import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class ArideOnboardingPage extends StatefulWidget {
	const ArideOnboardingPage({ super.key });

	@override
	State<ArideOnboardingPage> createState() => _ArideOnboardingPageState();
}

class _ArideOnboardingPageState extends State<ArideOnboardingPage> {
	late final AppConfig appConfig;
	late final PageController pageController;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
		pageController = PageController();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

		List<Map<String, dynamic>> get itemsSlide2 => [
		{
			'text': l10n.introMainSlide2Item1,
			'icon': '${appConfig.assetsPath}/introItemImage1.png'
		},
		{
			'text': l10n.introMainSlide2Item2,
			'icon': '${appConfig.assetsPath}/introItemImage2.png'
		},
		{
			'text': l10n.introMainSlide2Item3,
			'icon': '${appConfig.assetsPath}/introItemImage3.png'
		},
		{
			'text': l10n.introMainSlide2Item4,
			'icon': '${appConfig.assetsPath}/introItemImage4.png'
		}
	];

	List<Map<String, dynamic>> get itemsSlide4 => [
		{
			'text': l10n.introMainSlide4Residential,
			'icon': '${appConfig.assetsPath}/house.png'
		},
		{
			'text': l10n.introMainSlide4Travel,
			'icon': '${appConfig.assetsPath}/plane.png'
		},
		{
			'text': l10n.introMainSlide4Gamer,
			'icon': '${appConfig.assetsPath}/gamer.png'
		},
		{
			'text': l10n.introMainSlide4PortableEquipment,
			'icon': '${appConfig.assetsPath}/mobile.png'
		},
		{
			'text': l10n.introMainSlide4ProfessionalProtection,
			'icon': '${appConfig.assetsPath}/professional.png'
		}
	];

	List<Map<String, dynamic>> get itemsSlide5 => [
		{ 'text': l10n.introMainSlide5Item1 },
		{ 'text': l10n.introMainSlide5Item2 },
		{ 'text': l10n.introMainSlide5Item3 },
		{ 'text': l10n.introMainSlide5Item4 },
		{ 'text': l10n.introMainSlide5Item5 },
		{ 'text': l10n.introMainSlide5Item6 }
	];

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<OnboardingViewModel>.reactive(
			viewModelBuilder: () => getIt<OnboardingViewModel>(),
			builder: (context, model, child) {
				return Scaffold(
					appBar: MainAppBar(),
					drawer: MainDrawer(
						onLogoutUser: () { doNothing(); }, 
						onFragment: (fragment) {
                            context.pushAndRemoveUntilHome(
                                arguments: fragment
                            );
                        },
						appConfig: appConfig,
						isClientCredential: true
					),
					body: Container(
						color: AppColors.backgroundOnboarding,
						width: double.infinity,
						height: double.infinity,
						child: SafeArea(
							child: Column(
								children: [
									Expanded(
										child: PageView(
											controller: pageController,
											onPageChanged: (index) {
												model.setCurrentPage(index);
											},
											children: [
												ArideOnboardingSlide1(
													image: '${appConfig.assetsPath}/onboarding_1.png',
													title: l10n.introMainSlide1,
													description: AppLocalizations.of(context,)!.introMainDescriptionSlide1,
													appConfig: appConfig
												),

												ArideOnboardingSlide2(
													image: '${appConfig.assetsPath}/onboarding_2.png',
													title: l10n.introMainSlide2,
													items: itemsSlide2
												),

												ArideOnboardingSlide3(
													image: '${appConfig.assetsPath}/onboarding_3.png',
													title: l10n.introMainSlide3,
													onTap: () => context.pushAridePark(),
													appConfig: appConfig,
													description: l10n.introMainDescriptionSlide3,
													boldDescription: l10n.introMainDescriptionSlide3_2
												),

												ArideOnboardingSlide4(
													image: '${appConfig.assetsPath}/onboarding_4.png',
													title: l10n.introMainSlide4,
													onTap: () => context.pushAndRemoveUntilHome(
														arguments: HomeFragment.benefits
													),
													appConfig: appConfig,
													itemsSlide4: itemsSlide4
												),

												ArideOnboardingSlide5(
													image: '${appConfig.assetsPath}/onboarding_5.png',
													title: l10n.introMainSlide5,
													onTap: () => LaunchUtils.openUrl(appConfig.website),
													appConfig: appConfig,
													items: itemsSlide5
												)
											]
										)
									),

									if (model.currentPage.value != 0)
										_buildSlideButtons(
											model.currentPage.value,
											() {
												model.completeOnboarding();
												context.pushAndRemoveUntilLogin();
											}
										)
									else
										Padding(
											padding: const EdgeInsets.all(24),
											child: MainAppButton(
												label: l10n.introButtonStart.toUpperCase(),
												onPressed: () {
													pageController.nextPage(
														duration: Duration(milliseconds: 300),
														curve: Curves.easeInOut
													);
												},
												textColor: AppColors.textButton,
												borderRadius: appConfig.borderRadius,
												type: MainButtonType.none,
												backgroundColor: AppColors.primary
											)
										)
								]
							)
						)
					)
				);
			}
		);
	}

	Widget _buildSlideButtons(int currentPage, Function completeOnboarding) {
		final int totalPages = 5;
		final bool hasNextPage = currentPage < totalPages - 1;

		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 24),
			child: Row(
				mainAxisAlignment: MainAxisAlignment.spaceBetween,
				children: [
					if (hasNextPage)
						MainAppButton(
							label: l10n.introButtonSkip,
							onPressed: () {
								completeOnboarding();
							},
							width: null,
							textColor: AppColors.primary,
							fontSize: 16,
							fontWeight: FontWeight.w600,
							borderRadius: appConfig.borderRadius,
							type: MainButtonType.large,
							backgroundColor: AppColors.transparent
						)
					else
						Expanded(child: SpacerWidths.w10),

					MainAppButton(
						label: hasNextPage ? 
							l10n.introButtonNext : 
							l10n.introButtonEnter,
						onPressed: () {
							if (hasNextPage) {
								pageController.nextPage(
									duration: Duration(milliseconds: 300),
									curve: Curves.easeInOut
								);

								return;
							}

							completeOnboarding();
						},
						width: null,
						textColor: AppColors.primary,
						fontSize: 16,
						fontWeight: FontWeight.w600,
						borderRadius: appConfig.borderRadius,
						type: MainButtonType.large,
						backgroundColor: AppColors.transparent
					)
				]
			)
		);
	}
}
