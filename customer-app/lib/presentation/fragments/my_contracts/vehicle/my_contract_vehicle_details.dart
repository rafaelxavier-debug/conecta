import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get_it/get_it.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/icons/info_icon_card.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/virtual_plate.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/components/badge/contract_status_badge.dart';
import 'package:aride/presentation/components/vehicle/vehicle_informations_card.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class MyContractVehicleDetails extends StatefulWidget {
	final Contract contract;
	final Vehicle vehicle;

	const MyContractVehicleDetails({
		super.key,
		required this.contract,
		required this.vehicle
	});

	@override
	State<MyContractVehicleDetails> createState() => _MyContractVehicleDetailsState();
}


class _MyContractVehicleDetailsState extends State<MyContractVehicleDetails> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();

		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final Vehicle vehicle = widget.vehicle;
		final Contract contract = widget.contract;

		return Scaffold(
			resizeToAvoidBottomInset: true,
			appBar: MainAppBar(
				title: l10n.contractDetails,
				showBackButton: true,
				onBack: () => Navigator.of(context).pop(),
			),
			body: SafeArea(
				child: SingleChildScrollView(
					physics: const ClampingScrollPhysics(),
					child: Padding(
						padding: const EdgeInsets.all(16),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								VehicleInformationsCard(
									vehicle: vehicle,
									linkDownloadContract: contract.linkDownloadContract,
								),

								const Divider(),

								SpacerHeights.h15,

								contractInformation(vehicle, contract, l10n)
							]
						)
					)
				)
			)
		);
	}



	Widget contractInformation(
		Vehicle vehicle,
		Contract contract,
		AppLocalizations l10n
	) {
		return Column(
			spacing: 8,
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					children: [
						Expanded(
							child: Text(
								'${l10n.contract}: ${contract.contractCode}',
								style: TextStyles.bodySmall().copyWith(
									fontSize: 12,
									fontWeight: FontWeight.w500,
									color: AppColors.black
								)
							)
						),

						SpacerWidths.w8,

						ContractStatusBadge(isActive: contract.isActive),
					]
				),

				Row(
					mainAxisAlignment: MainAxisAlignment.spaceBetween,
					children: [
						Expanded(
							child: Text(
								'${l10n.contractLabelValidity}: ${contract.termOfContract}',
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 10,
									fontWeight: FontWeight.w300,
									color: AppColors.textGrey
								)
							)
						)
					]
				),

				SpacerHeights.h24,
				
				if(contract.licensePlate.isNotEmpty)...[
					VirtualPlate(
						plate: contract.licensePlate,
						appConfig: appConfig
					),

					SpacerHeights.h24,
				],
				
				_optionsListIcons(
					l10n: l10n,
					vehicle: vehicle,
					contract: contract
				)
			]
		);
	}

	Widget _optionsListIcons({
		required AppLocalizations l10n,
		required Vehicle vehicle,
		required Contract contract,
	}) {
		return LayoutBuilder(
			builder: (context, constraints) {
				const double spacing = 12;

				final double maxWidth = constraints.maxWidth,
					computedWidth = (maxWidth - spacing * 2) / 3,
					itemWidth = computedWidth > 0 ? computedWidth : maxWidth / 3;

				return Row(
					mainAxisAlignment: MainAxisAlignment.center,
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						SizedBox(
							width: itemWidth,
							child: InfoIconCard(
								text: l10n.contractItemPayments,
								icon: SvgPicture.asset('assets/icons/attach_money.svg'),
								width: double.infinity,
								borderColor: AppColors.primary,
								onTap: () {
									context.pushPayments(
										vehicle: vehicle,
										contract: contract
									);
								}
							)
						),

						const SizedBox(width: spacing),

						SizedBox(
							width: itemWidth,
							child: InfoIconCard(
								text: l10n.contractItemCoverages,
								icon: SvgPicture.asset('assets/icons/assignment.svg'),
								width: double.infinity,
								borderColor: AppColors.primary,
								onTap: () {
									context.pushCoverage(
										vehicle: vehicle,
										contract: contract
									);
								}
							)
						),

						const SizedBox(width: spacing),

						SizedBox(
							width: itemWidth,
							child: InfoIconCard(
								text: l10n.contractItemEmergencyContact,
								icon: SvgPicture.asset('assets/icons/call.svg'),
								width: double.infinity,
								borderColor: AppColors.primary
							)
						)
					]
				);
			}
		);
	}
}
