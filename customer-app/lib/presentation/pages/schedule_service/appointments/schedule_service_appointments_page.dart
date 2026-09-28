import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/service_appointment.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/service_appointment_card.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/pages/schedule_service/appointments/schedule_service_appointments_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/utils/noop.dart';

class ScheduleServiceAppointmentsPage extends StatefulWidget {
	const ScheduleServiceAppointmentsPage({super.key});

	@override
	State<ScheduleServiceAppointmentsPage> createState() =>
		_ScheduleServiceAppointmentsPageState();
}

class _ScheduleServiceAppointmentsPageState
	extends State<ScheduleServiceAppointmentsPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceAppointmentsViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceAppointmentsViewModel(),
			onViewModelReady: (model) {
				model.actionState.onChange.listen((state) {
					if (!context.mounted) return;

					context.handleAction(
						state: state.neu,
						appConfig: _appConfig,
						onSuccess: doNothing
					);
				});
			},
			builder: (context, model, child) {
				final AppState<List<ServiceAppointment>> state =
					model.appointmentsState.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceAppointmentsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<List<ServiceAppointment>>(
						state: state,
						emptyMessage: l10n.scheduleServiceAppointmentsEmpty,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: const ScheduleServiceStoreSkeleton(),
						contentBuilder: (appointments) => _buildContent(
							appointments,
							model,
							l10n
						)
					)
				);
			}
		);
	}

	Widget _buildContent(
		List<ServiceAppointment> appointments,
		ScheduleServiceAppointmentsViewModel model,
		AppLocalizations l10n
	) {
		return ListView.builder(
			padding: const EdgeInsets.all(16),
			itemCount: appointments.length,
			itemBuilder: (context, index) {
				final ServiceAppointment appointment = appointments[index];

				return ServiceAppointmentCard(
					appointment: appointment,
					onCancel: () => _confirmCancel(appointment, model, l10n),
					onAcceptReschedule: () => model.respondReschedule(
						appointmentId: appointment.id,
						accept: true
					),
					onRefuseReschedule: () => model.respondReschedule(
						appointmentId: appointment.id,
						accept: false
					)
				);
			}
		);
	}

	Future<void> _confirmCancel(
		ServiceAppointment appointment,
		ScheduleServiceAppointmentsViewModel model,
		AppLocalizations l10n
	) async {
		final bool? confirmed = await showDialog<bool>(
			context: context,
			builder: (dialogContext) => AlertDialog(
				backgroundColor: AppColors.white,
				title: Text(
					l10n.scheduleServiceAppointmentCancelTitle,
					style: TextStyles.cardHeading()
				),
				content: Text(
					l10n.scheduleServiceAppointmentCancelMessage,
					style: TextStyles.meta()
				),
				actions: [
					MainAppButton(
						label: l10n.scheduleServiceAppointmentKeep,
						onPressed: () => Navigator.of(dialogContext).pop(false),
						textColor: AppColors.black,
						borderColor: AppColors.inputBorder,
						borderRadius: 24,
						type: MainButtonType.small,
						fontSize: 12,
						width: null
					),

					MainAppButton(
						label: l10n.scheduleServiceAppointmentCancelConfirm,
						onPressed: () => Navigator.of(dialogContext).pop(true),
						backgroundColor: AppColors.black,
						textColor: AppColors.yellow100,
						borderRadius: 24,
						type: MainButtonType.small,
						fontSize: 12,
						width: null
					)
				]
			)
		);

		if (confirmed ?? false) {
			await model.cancel(appointment.id);
		}
	}
}
