import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/domain/entities/benefits.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/cards/benefits_card.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/fragments/benefits/benefits_viewmodel.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class BenefitsFragment extends StatefulWidget {
	const BenefitsFragment({ super.key });

	@override
	State<BenefitsFragment> createState() => _BenefitsFragmentState();
}

class _BenefitsFragmentState extends State<BenefitsFragment> {
	late final AppConfig appConfig;

	@override
	void initState() {
		appConfig = GetIt.instance<AppConfig>();

		super.initState();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<BenefitsViewModel>.reactive(
			viewModelBuilder: () => getIt<BenefitsViewModel>(),
			builder: (context, model, child) {
				final AppState<List<Benefits>> state = model.benefitsState.value;

				return StateHandler<List<Benefits>>(
					state: state,
					emptyMessage: AppLocalizations.of(context)!.equipmentModelsEmpty,
					toastBackgroundColor: appConfig.primaryColor,
					toastTextColor: appConfig.onPrimaryColor,
					contentBuilder: (benefitsList) {
						return ListView(
							padding: EdgeInsets.all(24),
							children: [
								ConfigBasedLayout(
									appConfig: appConfig,
									aride: Column(
										crossAxisAlignment: CrossAxisAlignment.start,
										children: [
											Text(
												AppLocalizations.of(context)!.drawerBenefits,
												style: TextStyles.subtitle(
													color: AppColors.header
												)
											),

											SpacerHeights.h24,

											Padding(
												padding: EdgeInsetsGeometry.symmetric(
													horizontal: 24
												),
												child: Text(
													AppLocalizations.of(context)!.benefitsDescription,
													style: TextStyles.caption,
													textAlign: TextAlign.center
												)
											),

											SpacerHeights.h24
										]
									),
									motochefe: SizedBox.shrink()
								),

								...List.generate(
									benefitsList.length,
									(index) => Column(
										children: [
											BenefitsCard(
												benefit: benefitsList[index],
												appConfig: appConfig
											),

											if (index < benefitsList.length - 1)
												SpacerHeights.h24
										]
									)
								)
							]
						);
					}
				);
			}
		);
	}
}
