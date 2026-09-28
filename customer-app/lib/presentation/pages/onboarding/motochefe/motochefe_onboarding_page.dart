import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/drawer/main_drawer.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/onboarding/onboarding_viewmodel.dart';
import 'package:aride/presentation/pages/onboarding/motochefe/motochefe_onboarding_first_slide.dart';
import 'package:aride/presentation/pages/onboarding/motochefe/motochefe_onboarding_generic_slide.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class MotochefeOnboardingPage extends StatefulWidget {
	const MotochefeOnboardingPage({ super.key });

	@override
	State<MotochefeOnboardingPage> createState() => _MotochefeOnboardingPageState();
}

class _MotochefeOnboardingPageState extends State<MotochefeOnboardingPage> {
	late final AppConfig appConfig;
	late final PageController pageController;
	late final List<Map<String, dynamic>> onboardingData;

	int get onboardingPageCount => 1 + onboardingData.length;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
		pageController = PageController();
	}

	@override
	void didChangeDependencies() {
		super.didChangeDependencies();

		onboardingData = getOnboardingData();
	}

	List<Map<String, dynamic>> getOnboardingData() {
		return [
			{
				'whiteTitle': AppLocalizations.of(context)!.introFlavorSlide2WhiteTitle,
				'yellowTitle': AppLocalizations.of(context)!.introFlavorSlide2YellowTitle,
				'description': AppLocalizations.of(context)!.introFlavorSlide2Description,
				'items': [
					AppLocalizations.of(context)!.introFlavorSlide2Item1,
					AppLocalizations.of(context)!.introFlavorSlide2Item2,
					AppLocalizations.of(context)!.introFlavorSlide2Item3
				],
				'warning': AppLocalizations.of(context)!.introFlavorSlide2Warning
			},
			{
				'image': '${appConfig.assetsPath}/onboarding_benefits.png',
				'whiteTitle': AppLocalizations.of(context)!.introFlavorSlide3WhiteTitle,
				'yellowTitle': AppLocalizations.of(context)!.introFlavorSlide3YellowTitle,
				'description': AppLocalizations.of(context)!.introFlavorSlide3Description
			},
			{
				'whiteTitle': AppLocalizations.of(context)!.introFlavorSlide4WhiteTitle,
				'yellowTitle': AppLocalizations.of(context)!.introFlavorSlide4YellowTitle,
				'description': AppLocalizations.of(context)!.introFlavorSlide4Description
			}
		];
	}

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
						decoration: AppColors.backgroundGradient != null ?
							BoxDecoration(gradient: AppColors.backgroundGradient) :
							BoxDecoration(color: AppColors.backgroundBottom),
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
												MotochefeOnboardingFirstSlide(
													type: StringConstants.slideWelcome,
													image: '${appConfig.assetsPath}/onboarding_1.png',
													logoPath: appConfig.logoPath,
													title: AppLocalizations.of(context)!.introFlavorSlide1Title,
													description: AppLocalizations.of(context)!.introFlavorSlide1Description,
												),

												...onboardingData.map((data) => MotochefeOnboardingGenericSlide(
													logoPath: appConfig.logoPath,
													image: data['image'],
													whiteTitle: data['whiteTitle']!,
													yellowTitle: data['yellowTitle']!,
													description: data['description']!,
													warning: data['warning'],
													items: data['items'] != null ? 
														List<String>.from(data['items']) : 
														null
												))
											]
										)
									),

									Row(
										mainAxisAlignment: MainAxisAlignment.center,
										children: List.generate(
											onboardingPageCount,
											(index) => buildDot(
												index,
												model.currentPage.value
											)
										)
									),

									Padding(
										padding: const EdgeInsets.all(24),
										child: MainAppButton(
											label: isLastPage(model.currentPage.value, onboardingPageCount)
												? AppLocalizations.of(context)!.introButtonStart
												: AppLocalizations.of(context)!.introButtonNext,
											onPressed: () {
												if (!isLastPage(model.currentPage.value, onboardingPageCount)) {
													pageController.nextPage(
														duration: const Duration(milliseconds: 300),
														curve: Curves.easeInOut,
													);
												} else {
													model.completeOnboarding();
													context.pushAndRemoveUntilSplash();
												}
											},
											textColor: AppColors.textButton,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.none,
											backgroundColor: AppColors.primary
										)
									),

									SpacerHeights.h16
								]
							)
						)
					)
				);
			}
		);
	}

	Widget buildDot(int index, int currentPage) {
		final bool isActiveOrPassed = index <= currentPage;

		return AnimatedContainer(
			duration: const Duration(milliseconds: 200),
			margin: const EdgeInsets.symmetric(horizontal: 5),
			height: 10,
			width: 10,
			decoration: BoxDecoration(
				color: isActiveOrPassed ? 
					AppColors.primary : 
					Colors.transparent,
				border: Border.all(
					color: AppColors.primary,
					width: 1
				),
				borderRadius: BorderRadius.circular(5)
			)
		);
	}

	bool isLastPage(int currentPage, int totalPages) {
		return currentPage == totalPages - 1;
	}
}
