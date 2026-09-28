import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/step_progress_bar.dart';
import 'package:aride/presentation/enums/register_vehicle_step.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/pages/register/vehicle/reading_document_overlay.dart';
import 'package:aride/presentation/pages/register/vehicle/register_vehicle_step_terms.dart';
import 'package:aride/presentation/pages/register/vehicle/register_vehicle_viewmodel.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_battery.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_info.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_purchase_data.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_vehicle_details.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_vehicle_name.dart';
import 'package:aride/presentation/pages/register/vehicle/steps/step_vehicle_type.dart';
import 'package:aride/presentation/models/register_vehicle_data.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/noop.dart';

class RegisterVehiclePage extends StatefulWidget {
  const RegisterVehiclePage({super.key});

  @override
  State<RegisterVehiclePage> createState() => _RegisterVehiclePageState();
}

class _RegisterVehiclePageState extends State<RegisterVehiclePage> {
  late final AppConfig _appConfig;

  final GlobalKey<FormState> _vehicleTypeKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _purchaseDataKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _vehicleDetailsKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _batteryKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _nameKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _termsKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _appConfig = GetIt.instance<AppConfig>();
  }

  void _submit(GlobalKey<FormState> key, VoidCallback onNext) {
    FocusScope.of(context).unfocus();

    if (key.currentState!.validate()) {
      onNext();
    }
  }

  GlobalKey<FormState> _keyForStep(RegisterVehicleStep step) {
    return switch (step) {
      RegisterVehicleStep.vehicleType => _vehicleTypeKey,
      RegisterVehicleStep.purchaseData => _purchaseDataKey,
      RegisterVehicleStep.vehicleDetails => _vehicleDetailsKey,
      RegisterVehicleStep.battery => _batteryKey,
      RegisterVehicleStep.name => _nameKey,
      RegisterVehicleStep.terms => _termsKey,
    };
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<RegisterVehicleViewModel>.reactive(
      viewModelBuilder: () => RegisterVehicleViewModel(),
      onViewModelReady: (model) {
        model
          ..registerState.onChange.listen((state) {
            if (!context.mounted) return;
            context.handleAction(
              state: state.neu,
              appConfig: _appConfig,
              onSuccess: () {
                context
                  ..showAppToast(
                    AppLocalizations.of(context)!.registerVehicleToastSuccess,
                    ToastConfig(
                      backgroundColor: _appConfig.primaryColor,
                      textColor: _appConfig.onPrimaryColor,
                    ),
                  )
                  ..pushAndRemoveUntilHome();
              },
            );
          })
          ..invoiceOcrFailed.onChange.listen((notification) {
            if (!notification.neu || !context.mounted) return;

            context.showAppToast(
              AppLocalizations.of(
                context,
              )!.registerVehicleToastInvoiceOcrFailed,
              ToastConfig(
                backgroundColor: _appConfig.primaryColor,
                textColor: _appConfig.onPrimaryColor,
              ),
            );

            model.acknowledgeInvoiceOcrFailed();
          })
          ..cameraPermissionDenied.onChange.listen((notification) {
            if (!notification.neu || !context.mounted) return;

            context.showAppToast(
              AppLocalizations.of(
                context,
              )!.registerVehicleToastCameraPermissionDenied,
              ToastConfig(
                backgroundColor: _appConfig.primaryColor,
                textColor: _appConfig.onPrimaryColor,
              ),
            );

            model.acknowledgeCameraPermissionDenied();
          });
      },
      builder: (context, model, _) {
        if (model.isReadingDocument.value) {
          return ReadingDocumentOverlay(appConfig: _appConfig);
        }

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, __) {
            if (didPop) {
              return;
            }

            if (!model.goBack()) {
              Navigator.of(context).pop();
            }
          },
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Scaffold(
              appBar: MainAppBar(
                title: AppLocalizations.of(context)!.registerVehicleTitle,
                showBackButton: true,
                showNotifications: false,
                onBack: () {
                  if (!model.goBack()) {
                    Navigator.of(context).pop();
                  }
                },
              ),
              body: _buildBody(context, model),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, RegisterVehicleViewModel model) {
    if (model.showInfoScreen.value) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
          child: RegisterVehicleStepInfo(
            appConfig: _appConfig,
            onStart: model.startRegistration,
          ),
        ),
      );
    }

    return StateHandler<RegisterVehicleData>(
      state: model.pageState.value,
      toastBackgroundColor: _appConfig.primaryColor,
      toastTextColor: _appConfig.onPrimaryColor,
      contentBuilder: (data) => _buildContent(context, model, data),
    );
  }

  Widget _buildContent(
    BuildContext context,
    RegisterVehicleViewModel model,
    RegisterVehicleData data,
  ) {
    final bool keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Column(
          children: [
            SpacerHeights.h24,

            StepProgressBar(totalSteps: 6, completedSteps: model.progressStep),

            SpacerHeights.h16,

            Expanded(child: _buildStep(model, data)),

            if (!keyboardOpen) ...[SpacerHeights.h16, _buildButton(model)],
          ],
        ),
      ),
    );
  }

  Widget _buildStep(RegisterVehicleViewModel model, RegisterVehicleData data) {
    return switch (model.currentStep.value) {
      RegisterVehicleStep.vehicleType => RegisterVehicleStepVehicleType(
        appConfig: _appConfig,
        formKey: _vehicleTypeKey,
        isNewVehicle: model.isNewVehicle.value,
        hasInvoice: model.hasInvoice.value,
        invoiceFilePath: model.invoiceFilePath.value,
        onVehicleTypeChanged: model.setIsNewVehicle,
        onHasInvoiceChanged: model.toggleHasInvoice,
        onTakePhoto: model.pickFromCamera,
        onSelectFile: model.pickFromFile,
        onViewInvoice: model.viewInvoice,
        onRemoveInvoice: model.removeInvoice,
      ),

      RegisterVehicleStep.purchaseData => RegisterVehicleStepPurchaseData(
        appConfig: _appConfig,
        formKey: _purchaseDataKey,
        purchaseDateController: model.purchaseDateController,
        valueController: model.valueController,
        stores: model.pageState.value.data?.stores ?? [],
        selectedStore: model.pageState.value.data?.selectedStore,
        storeLockedByInvoice: model.storeLockedByInvoice,
        onStoreChanged: model.setStore,
        storeFilterFn: model.storeFilterFn,
      ),

			RegisterVehicleStep.vehicleDetails =>
				RegisterVehicleStepVehicleDetails(
					appConfig: _appConfig,
					formKey: _vehicleDetailsKey,
					registerData: data,
					selectedType: model.selectedType.value,
					selectedModel: model.selectedModel.value,
					selectedYear: model.selectedYear.value,
					years: model.years.value,
					chassiController: model.chassiController,
					onTypeChanged: model.setType,
					onModelChanged: model.setModel,
					onYearChanged: model.setYear
				),

      RegisterVehicleStep.battery => RegisterVehicleStepBattery(
        appConfig: _appConfig,
        formKey: _batteryKey,
        batteryModelController: model.batteryModelController,
        batterySerialNumberController: model.batterySerialNumberController,
      ),

      RegisterVehicleStep.name => RegisterVehicleStepName(
        appConfig: _appConfig,
        formKey: _nameKey,
        nameController: model.nameController,
      ),

      RegisterVehicleStep.terms => RegisterVehicleStepTerms(
        appConfig: _appConfig,
        formKey: _termsKey,
        nameController: model.nameController,
        terms: model.terms.value,
        onTermsChanged: model.setTermsAccepted,
        onDone: (key) => _submit(key, model.nextStep),
      ),
    };
  }

  Widget _buildButton(RegisterVehicleViewModel model) {
    final bool isLastStep = model.isLastStep, enabled = model.isButtonEnabled;
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return MainAppButton(
      label: isLastStep
          ? l10n.registerVehicleButtonRegister
          : l10n.registerVehicleButtonNext,
      onPressed: enabled
          ? () => _submit(_keyForStep(model.currentStep.value), model.nextStep)
          : doNothing,
      textColor: _appConfig.onPrimaryColor,
      borderRadius: _appConfig.borderRadius,
      type: MainButtonType.large,
      backgroundColor: enabled
          ? _appConfig.primaryColor
          : AppColors.primaryDark,
      isLoading: model.isBusy,
    );
  }
}
