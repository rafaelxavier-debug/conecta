import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/aride_park_benefits.dart';
import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/presentation/models/aride_park_data.dart';
import 'package:aride/presentation/components/cards/aride_park_card.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/launch_utils.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/di/injection.dart';

class ArideParkPage extends StatefulWidget {
	const ArideParkPage({super.key});

	@override
	State<ArideParkPage> createState() => _ArideParkPageState();
}

class _ArideParkPageState extends State<ArideParkPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<ArideParkViewModel>.reactive(
			viewModelBuilder: () => getIt<ArideParkViewModel>(),
			builder: (context, model, child) {
				final AppLocalizations l10n = AppLocalizations.of(context)!;
				final AppState<ArideParkData> state = model.arideParkState.value;

				return Scaffold(
					resizeToAvoidBottomInset: true,
					appBar: MainAppBar(
						title: l10n.drawerAridePark,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<ArideParkData>(
						state: state,
						emptyMessage: AppLocalizations.of(context)!.equipmentModelsEmpty,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						contentBuilder: (data) {
							return SizedBox(
								width: double.infinity,
								height: double.infinity,
								child: SafeArea(
									bottom: true,
									child: SingleChildScrollView(
										physics: ClampingScrollPhysics(),
										child: Column(
											crossAxisAlignment: CrossAxisAlignment.center,
											children: [
												_buildHeader(),
												_buildTitle(l10n),

												ArideParkCard(
													title: l10n.drawerBenefits,
													onTapButton: () {
														LaunchUtils.openUrl(StringConstants.arideParkList);
													},
													buttonTittle: l10n.seeNearbyUnits,
													appConfig: appConfig,
													child: _buildBenefits(data.arideParkBenefits)
												),

												ArideParkCard(
													title: l10n.howToUseTitle,
													onTapButton: () {
														if (model.isClient) {
															context.pushArideParkVirtualPlate();
														} else {
															context.pushArideParkVirtualPlateNoClient();
														}
													},
													buttonTittle: l10n.seeVirtualPlate,
													appConfig: appConfig,
													child: _buildHowToUse(l10n)
												),

												_buildClickHere(l10n),

												Text(
													l10n.joinClubMessage,
													textAlign: TextAlign.center,
													style: TextStyles.bodySmall().copyWith(
														fontSize: 12,
														color: AppColors.black,
														fontWeight: FontWeight.w300
													)
												),

												SpacerHeights.h16,

												_buildFooter(l10n)
											]
										)
									)
								)
							);
						}
					)
				);
			}
		);
	}

	Widget _buildHeader() {
		return Column(
			children: [
				Container(
					color: appConfig.backgroundDrawer,
					width: double.infinity,
					child: Image.asset('assets/aride_park/aride_park_logo.png')
				)
			]
		);
	}

	Widget _buildTitle(AppLocalizations l10n) {
		return Padding(
			padding: const EdgeInsets.all(16.0),
			child: Column(
				spacing: 14,
				children: [
					Text(
						l10n.safetyMessage,
						textAlign: TextAlign.center,
						style: TextStyles.cardTitle(20)
					),

					Text(
						l10n.arideParkDescription,
						textAlign: TextAlign.center,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 12,
							color: AppColors.black,
							fontWeight: FontWeight.w300
						)
					),

					Text(
						l10n.exclusivePartnership,
						textAlign: TextAlign.center,
						style: TextStyles.bodySmall().copyWith(
							fontSize: 10,
							fontWeight: FontWeight.w300,
							color: AppColors.textDark
						)
					)
				]
			)
		);
	}

	Widget _buildClickHere(AppLocalizations l10n) {
		return Padding(
			padding: const EdgeInsets.all(16.0),
			child: Row(
				spacing: 10,
				crossAxisAlignment: CrossAxisAlignment.center,
				mainAxisAlignment: MainAxisAlignment.center,
				children: [
					Text(
						l10n.notClientQuestion,
						textAlign: TextAlign.center,
						style: TextStyles.bodyMedium().copyWith(
							fontSize: 16,
							color: AppColors.black,
							fontWeight: FontWeight.w700
						)
					),

					Flexible(
						child: GestureDetector(
							onTap: () => LaunchUtils.openUrl(appConfig.website),
							child: Text(
								l10n.clickHere,
								textAlign: TextAlign.center,
								style: TextStyles.subtitle().copyWith(fontSize: 16)
							)
						)
					)
				]
			)
		);
	}

	Widget _buildBenefits(List<ArideParkBenefits> benefitsList) {
		return Padding(
			padding: const EdgeInsets.only(top: 16.0, bottom: 16),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: benefitsList.map((benefits) {
					return Padding(
						padding: const EdgeInsets.only(top: 4.0, bottom: 4),
						child: Row(
							crossAxisAlignment: CrossAxisAlignment.center,
							mainAxisAlignment: MainAxisAlignment.start,
							children: [
								SvgPicture.asset(
									'assets/icons/check.svg',
									width: 26,
									height: 26
								),

								SpacerWidths.w10,

								Expanded(
									child: Text(
										benefits.name.orEmpty(),
										textAlign: TextAlign.start,
										style: TextStyles.bodySmall().copyWith(
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w300
										)
									)
								)
							]
						)
					);
				}).toList()
			)
		);
	}

	Widget _buildHowToUse(AppLocalizations l10n) {
		final List<String> steps = [
			l10n.howToUseStep1,
			l10n.howToUseStep2,
			l10n.howToUseStep3,
			l10n.howToUseStep4,
			l10n.howToUseStep5,
			l10n.howToUseStep6
		];

		return Padding(
			padding: const EdgeInsets.only(top: 16.0, bottom: 16),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: List.generate(steps.length, (index) {
					return Padding(
						padding: const EdgeInsets.only(bottom: 4, top: 4),
						child: Text(
							'${index + 1}.  ${steps[index]}',
							textAlign: TextAlign.start,
							style: TextStyles.bodySmall().copyWith(
								fontSize: 12,
								color: AppColors.black,
								fontWeight: FontWeight.w300
							)
						)
					);
				})
			)
		);
	}

	Widget _buildFooter(AppLocalizations l10n) {
		return Container(
			padding: EdgeInsets.all(16),
			width: double.infinity,
			color: AppColors.footerColor,
			child: Text(
				l10n.termsDisclaimer,
				textAlign: TextAlign.center,
				style: TextStyles.bodySmall().copyWith(
					fontSize: 10,
					color: AppColors.black,
					fontWeight: FontWeight.w300
				)
			)
		);
	}
}
