import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/presentation/models/aride_park_data.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/sections/benefits_section.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/launch_utils.dart';

import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/di/injection.dart';

class ArideParkVirtualPlateNoClientPage extends StatefulWidget {
	const ArideParkVirtualPlateNoClientPage({super.key});

	@override
	State<ArideParkVirtualPlateNoClientPage> createState() =>
		_ArideParkVirtualPlateNoClientPageState();
}

class _ArideParkVirtualPlateNoClientPageState
	extends State<ArideParkVirtualPlateNoClientPage> {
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
						title: l10n.virtualPlate,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<ArideParkData>(
						state: state,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						contentBuilder: (data) {
							return SizedBox(
								width: double.infinity,
								height: double.infinity,
								child: SafeArea(
									bottom: false,
									child: SingleChildScrollView(
										physics: ClampingScrollPhysics(),
										child: Padding(
											padding: const EdgeInsets.all(16.0),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.center,
												children: [
													SpacerHeights.h16,

													Text(
														l10n.noActiveContractMessage,
														textAlign: TextAlign.center,
														style: TextStyles.bodySmall().copyWith(
															fontSize: 12,
															color: AppColors.black,
															fontWeight: FontWeight.w500
														)
													),

													SpacerHeights.h32,

													Padding(
														padding: const EdgeInsets.only(top: 16, bottom: 16),
														child: MainAppButton(
															label: l10n.becomeClient,
															onPressed: () =>
																LaunchUtils.openUrl(appConfig.website),
															textColor: appConfig.onPrimaryColor,
															borderRadius: appConfig.borderRadius,
															backgroundColor: appConfig.primaryColor,
															type: MainButtonType.large,
															isLoading: model.isBusy
														)
													),

													SpacerHeights.h32,

													BenefitsSection(
														benefitsList: data.benefits,
														appConfig: appConfig
													)
												]
											)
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
}
