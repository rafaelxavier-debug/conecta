import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/cards/virtual_plate_card.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/di/injection.dart';

class ArideParkVirtualPlatePage extends StatefulWidget {
	const ArideParkVirtualPlatePage({ super.key });

	@override
	State<ArideParkVirtualPlatePage> createState() => _ArideParkVirtualPlatePageState();
}

class _ArideParkVirtualPlatePageState extends State<ArideParkVirtualPlatePage> {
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

				return Scaffold(
					resizeToAvoidBottomInset: true,
					appBar: MainAppBar(
						title: l10n.virtualPlate,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: SizedBox(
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
												l10n.useVirtualPlate,
												textAlign: TextAlign.center,
												style: TextStyles.bodySmall().copyWith(
													fontSize: 12,
													color: AppColors.black,
													fontWeight: FontWeight.w500
												)
											),

											SpacerHeights.h32,

											VirtualPlateCard(
												vehicleName: 'Nome do veículo',
												vehicle: 'Jet',
												vehicleType: 'Autopropelido',
												plate: 'ARI1D34',
												imageUrl:
													'https://images.tcdn.com.br/img/img_prod/1263757/scooter_eletrica_x12_1000w_sem_cnh_moto_chefe_19_1_3d9cdf9c6e215646bb3f75ad66f90446.jpg',
												countryFlagUrl: 'assets/aride_park/brflag.png',
												appConfig: appConfig
											)
										]
									)
								)
							)
						)
					)
				);
			}
		);
	}
}
