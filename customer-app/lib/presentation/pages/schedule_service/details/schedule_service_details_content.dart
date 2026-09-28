import 'package:aride/presentation/pages/schedule_service/schedule_service_progress_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_dropdown_form_field.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceDetailsContent extends StatelessWidget {
	final AppLocalizations l10n;
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final List<Vehicle> vehicles;
	final Vehicle? selectedVehicle;
	final TextEditingController kmController, observationsController;
	final ValueChanged<Vehicle?> onVehicleChanged;
	final VoidCallback onNext;

	const ScheduleServiceDetailsContent({
		super.key,
		required this.l10n,
		required this.appConfig,
		required this.formKey,
		required this.vehicles,
		required this.selectedVehicle,
		required this.kmController,
		required this.observationsController,
		required this.onVehicleChanged,
		required this.onNext
	});

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: () => FocusScope.of(context).unfocus(),
			child: Padding(
				padding: const EdgeInsets.symmetric(horizontal: 16),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						SpacerHeights.h48,

						const ScheduleServiceProgressDivider(step: 1, totalSteps: 2),

						SpacerHeights.h24,

						Expanded(
							child: Form(
								key: formKey,
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										MainDropdownFormField<Vehicle>(
											label: l10n.scheduleServiceDetailsLabelVehicle,
											borderRadius: appConfig.borderRadius,
											items: vehicles,
											value: selectedVehicle,
											labelColor: AppColors.black,
											labelBuilder: (v) =>
												v.name.isNotEmpty ? v.name : v.modelName,
											onChanged: onVehicleChanged,
											validator: (v) => v == null ?
												l10n.scheduleServiceDetailsHintVehicle :
												null
										),

										SpacerHeights.h16,

										MainTextFormField(
											controller: kmController,
											label: l10n.scheduleServiceDetailsLabelKm,
											labelColor: AppColors.black,
											borderRadius: appConfig.borderRadius,
											keyboardType: TextInputType.number,
											inputFormatters: [FilteringTextInputFormatter.digitsOnly],
											unfocusOnTapOutside: true
										),

										SpacerHeights.h16,

										MainTextFormField(
											controller: observationsController,
											label: l10n.scheduleServiceDetailsLabelObservations,
											hintText: l10n.scheduleServiceDetailsHintObservations,
											labelColor: AppColors.black,
											borderRadius: appConfig.borderRadius,
											keyboardType: TextInputType.multiline,
											maxLines: 5,
											unfocusOnTapOutside: true
										)
									]
								)
							)
						),

						SpacerHeights.h16,

						MainAppButton(
							label: l10n.scheduleServiceButtonNext,
							onPressed: onNext,
							backgroundColor: AppColors.primary,
							textColor: AppColors.black,
							borderRadius: 24,
							type: MainButtonType.large
						),

						SpacerHeights.h24
					]
				)
			)
		);
	}
}
