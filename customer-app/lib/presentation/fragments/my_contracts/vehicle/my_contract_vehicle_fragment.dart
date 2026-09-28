import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get_it/get_it.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/di/injection.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/insure.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/presentation/models/my_contracts_data.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/vehicle/vehicle_header.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/my_contracts/vehicle/contract_vehicle_card.dart';
import 'package:aride/presentation/fragments/my_contracts/vehicle/my_contracts_vehicle_viewmodel.dart';
import 'package:aride/presentation/fragments/my_contracts/no_contracts_section.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/launch_utils.dart';

class MyContractVehicleFragment extends StatefulWidget {
  final Vehicle vehicle;
  final Function(Vehicle)? onVehicleChanged;

  const MyContractVehicleFragment({
    super.key,
    required this.vehicle,
    this.onVehicleChanged,
  });

  @override
  State<MyContractVehicleFragment> createState() =>
      _MyContractVehicleFragmentState();
}

class _MyContractVehicleFragmentState extends State<MyContractVehicleFragment> {
  late final AppConfig appConfig;

  @override
  void initState() {
    super.initState();
    appConfig = GetIt.instance<AppConfig>();
  }

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MyContractsVehicleViewModel>.reactive(
      viewModelBuilder: () =>
          getIt<MyContractsVehicleViewModel>(param1: widget.vehicle),
      disposeViewModel: false,
      builder: (context, model, child) {
        final AppState<MyContractsData> state = model.myContractsState.value;
        final Vehicle vehicle = widget.vehicle;
        final bool isLoading = state.isLoading,
            hasContracts =
                state.data != null && state.data!.contracts.isNotEmpty;

        return Scaffold(
          resizeToAvoidBottomInset: true,
          body: Skeletonizer(
            enabled: isLoading,
            enableSwitchAnimation: true,
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Skeleton.ignore(
                        child: VehicleHeader(
                          vehicles: model.allVehicles,
                          hasSession: true,
                          onVehicleSelected: widget.onVehicleChanged,
                        ),
                      ),

                      if (isLoading || hasContracts) ...[
                        vehicleInformations(vehicle),
                        const Divider(),
                        _contracts(isLoading, state.data?.contracts ?? []),
                      ] else
                        NoContractSection(
                          appConfig: appConfig,
                          benefitsList: state.data?.benefits,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget vehicleInformations(Vehicle vehicle) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SpacerHeights.h16,

          Text(
            vehicle.name,
            textAlign: TextAlign.start,
            style: TextStyles.bodyMRegular.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
              height: 1,
            ),
          ),

          SpacerHeights.h16,

          Text(
            vehicle.equipmentTypeName,
            textAlign: TextAlign.start,
            style: TextStyles.bodyMRegular.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
          ),

          Text(
            vehicle.modelName,
            textAlign: TextAlign.start,
            style: TextStyles.bodyMRegular.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
          ),

          SpacerHeights.h16,

          Text(
            '${l10n.chassis}: ${vehicle.chassiNumber}',
            style: TextStyles.bodyMRegular.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: AppColors.black,
            ),
          ),

		// TODO - RETIRADO NESSA VERSAO
        //   Text(
        //     '${l10n.warranty} - ${vehicle.warranty}',
        //     style: TextStyles.bodyMRegular.copyWith(
        //       fontWeight: FontWeight.w500,
        //       fontSize: 12,
        //       color: AppColors.black,
        //     ),
        //   ),

          SpacerHeights.h16,

          _rowIcons(vehicle.nameUserManual),
        ],
      ),
    );
  }

  Widget _rowIcons(String nameUserManual) {
    return Row(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buttonIcons(
          l10n.equipmentModelsVehicleManual,
          'assets/icons/manual_icon.svg',
          () => LaunchUtils.openUrl(nameUserManual),
        ),
      ],
    );
  }

  Widget _buttonIcons(String title, String asset, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 62,
        child: Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(asset),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyles.bodyMRegular.copyWith(
                fontWeight: FontWeight.w300,
                fontSize: 10,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contracts(bool isLoading, List<Contract> contractsList) {
    if (isLoading) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: List.generate(
            3,
            (_) => Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: ContractVehicleCard(
                contractNumber: '---',
                termOfContract: '---',
                virtualPlate: '---',
                status: true,
                warranty: '---',
                appConfig: appConfig,
                hasVirtualPlate: false,
                onTap: null,
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            l10n.contracts,
            style: TextStyles.subtitle(color: AppColors.black),
          ),
        ),

        ...contractsList.map((contract) {
          final InsuredItem insured = contract.insuredItem!;

          return ContractVehicleCard(
            contractNumber: contract.contractCode,
            termOfContract: contract.termOfContract,
            virtualPlate: contract.licensePlate,
            status: contract.isActive,
            warranty: '${insured.yearOfManufacture}',
            appConfig: appConfig,
            hasVirtualPlate: contract.licensePlate.isNotEmpty,
            onTap: () => context.pushContractVehicleDetails(
              contract: contract,
              vehicle: widget.vehicle,
            ),
          );
        }),
      ],
    );
  }
}
