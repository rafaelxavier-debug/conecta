import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/contract_information_card.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/coverage/coverage_content.dart';
import 'package:aride/presentation/pages/coverage/coverage_motochefe_header.dart';
import 'package:aride/presentation/pages/coverage/coverage_skeleton.dart';
import 'package:aride/presentation/pages/coverage/coverage_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/utils/noop.dart';

class CoveragePage extends StatelessWidget {
	final Vehicle? vehicle;
	final Contract contract;

	const CoveragePage({super.key, this.vehicle, required this.contract});

	@override
	Widget build(BuildContext context) {
		final AppConfig appConfig = GetIt.instance<AppConfig>();
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Scaffold(
			backgroundColor: AppColors.white,
			appBar: MainAppBar(
				title: l10n.contractItemCoverages,
				showBackButton: true,
				onBack: () => Navigator.of(context).pop(),
			),
			body: SafeArea(
				child: ViewModelBuilder<CoverageViewModel>.reactive(
					viewModelBuilder: () => CoverageViewModel(),
					onViewModelReady: (m) => m.loadProducts(contract.contractId),
					builder: (context, model, child) =>
						StateHandler<List<ContractProduct>>(
							state: model.productsState.value,
							loadingWidget: const CoverageSkeleton(),
							toastBackgroundColor: AppColors.primary,
							toastTextColor: AppColors.white,
							contentBuilder: (products) => SingleChildScrollView(
								physics: const ClampingScrollPhysics(),
								padding: const EdgeInsets.all(16),
								child: CoverageContent(
									contract: contract,
									products: products,
									contractWidget: ConfigBasedLayout(
										appConfig: appConfig,
										aride: _arideHeader(context, appConfig),
										motochefe: CoverageMotochefeHeader(
											vehicle: vehicle,
											contract: contract,
										),
									),
								),
							),
						),
				),
			),
		);
	}

	Widget _arideHeader(BuildContext context, AppConfig appConfig) =>
			ContractInformationCard(
				appConfig: appConfig,
				contract: contract,
				showVirtualPlateWidget: false,
				onTapCoverages: doNothing,
				onTapPayments: () => context.pushPayments(contract: contract),
			);
}
