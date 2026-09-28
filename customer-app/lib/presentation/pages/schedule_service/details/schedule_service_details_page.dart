import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/schedule_service/details/schedule_service_details_content.dart';
import 'package:aride/presentation/pages/schedule_service/details/schedule_service_details_viewmodel.dart';
import 'package:aride/presentation/routes/app_routes.dart';

class ScheduleServiceDetailsPage extends StatefulWidget {
	final ServiceType serviceType;

	const ScheduleServiceDetailsPage({super.key, required this.serviceType});

	@override
	State<ScheduleServiceDetailsPage> createState() =>
		_ScheduleServiceDetailsPageState();
}

class _ScheduleServiceDetailsPageState
	extends State<ScheduleServiceDetailsPage> {
	late final AppConfig _appConfig;
	final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	void _back(BuildContext context) {
		final NavigatorState navigator = Navigator.of(context);
		if (navigator.canPop()) {
			navigator.pop();

			return;
		}

		navigator.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
	}

	void _onNext(BuildContext context, ScheduleServiceDetailsViewModel model) {
		final Vehicle? vehicle = model.selectedVehicle.value;
		final bool isFormValid = _formKey.currentState?.validate() ?? false;
		if (!isFormValid || vehicle == null) return;

		context.pushScheduleServiceCalendar(
			serviceType: widget.serviceType,
			vehicle: vehicle,
			km: model.kmController.text,
			observations: model.observationsController.text
		);
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceDetailsViewModel>.reactive(
			viewModelBuilder: () =>
				ScheduleServiceDetailsViewModel(serviceType: widget.serviceType),
			builder: (context, model, child) {
				return Scaffold(
					appBar: MainAppBar(
						title: l10n.scheduleServiceDetailsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => _back(context)
					),
					body: ScheduleServiceDetailsContent(
						l10n: l10n,
						appConfig: _appConfig,
						formKey: _formKey,
						vehicles: model.vehicles.value,
						selectedVehicle: model.selectedVehicle.value,
						kmController: model.kmController,
						observationsController: model.observationsController,
						onVehicleChanged: model.selectVehicle,
						onNext: () => _onNext(context, model)
					)
				);
			}
		);
	}
}
