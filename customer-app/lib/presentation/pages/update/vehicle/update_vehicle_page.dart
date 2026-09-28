import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/pages/update/vehicle/update_vehicle_form.dart';
import 'package:aride/presentation/pages/update/vehicle/update_vehicle_viewmodel.dart';

import 'package:aride/presentation/models/update_vehicle_data.dart';
import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/di/injection.dart';

class EditVehiclePage extends StatefulWidget {
  final Vehicle vehicle;

  const EditVehiclePage({super.key, required this.vehicle});

  @override
  State<EditVehiclePage> createState() => _EditVehiclePageState();
}

class _EditVehiclePageState extends State<EditVehiclePage> {
  late final AppConfig appConfig;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    appConfig = GetIt.instance<AppConfig>();
  }

  void _submit(Function onSubmit) {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      onSubmit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<UpdateVehicleViewModel>.reactive(
      viewModelBuilder: () => getIt<UpdateVehicleViewModel>(),
      onViewModelReady: (model) {
        model
          ..pageState.onChange.listen((state) {
            if (state.neu.isSuccess) {
              model.fillVehicleData(widget.vehicle);
            }
          })
          ..updateState.onChange.listen((state) {
            if (!context.mounted) return;

            context.handleAction(
              state: state.neu,
              appConfig: appConfig,
              onSuccess: () {
                context
                  ..showAppToast(
                    AppLocalizations.of(context)!.updateVehicleToastSuccess,
                    ToastConfig(
                      backgroundColor: appConfig.primaryColor,
                      textColor: appConfig.onPrimaryColor,
                    ),
                  )
                  ..pushAndRemoveUntilHome();
              },
            );
          });
      },
      builder: (context, model, child) {
        final AppState<UpdateVehicleData> state = model.pageState.value;

				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.updateVehicleTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<UpdateVehicleData>(
						state: state,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						contentBuilder: (data) {
							return SafeArea(
								child: SingleChildScrollView(
									padding: const EdgeInsetsGeometry.all(24),
									child: Column(
										children: [
											EditVehicleForm(
												appConfig: appConfig,
												formKey: _formKey,
												updateData: data,
												chassiController: model.chassiController,
												batteryModelController: model.batteryModelController,
												batterySerialNumberController: model.batterySerialNumberController,
												valueController: model.valueController,
												nameControler: model.nameController,
												selectedType: model.selectedType.value,
												selectedModel: model.selectedModel.value,
												selectedYearOfManufacture: model.selectedYearOfManufacture.value,
												yearsOfManufacture: model.yearsOfManufacture.value,
												setType: (value) => model.setEquipmentType(value),
												setModel: (value) => model.setEquipmentModel(value),
												setYearOfManufacture: (value) => model.setYearOfManufacture(value),
												onDone: () {
													_submit(
														() => model.update()
													);
												}
											),

                      SpacerHeights.h40,

                      MainAppButton(
                        label: AppLocalizations.of(
                          context,
                        )!.updateVehicleButtonUpdate,
                        onPressed: () {
                          _submit(() => model.update());
                        },
                        textColor: appConfig.onPrimaryColor,
                        borderRadius: appConfig.borderRadius,
                        type: MainButtonType.large,
                        backgroundColor: appConfig.primaryColor,
                        isLoading: model.isBusy,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
