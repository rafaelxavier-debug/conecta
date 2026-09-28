import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';
import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_content.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_skeleton.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceFragment extends StatefulWidget {
	final VoidCallback onGoToOthers;

	const ScheduleServiceFragment({
		super.key,
		required this.onGoToOthers
	});

	@override
	State<ScheduleServiceFragment> createState() => _ScheduleServiceFragmentState();
}

class _ScheduleServiceFragmentState extends State<ScheduleServiceFragment> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceViewModel(),
			builder: (context, model, child) {
				final AppState<List<ServiceType>> state = model.serviceTypesState.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					body: SafeArea(
						child: StateHandler<List<ServiceType>>(
							state: state,
							emptyMessage: l10n.scheduleServiceEmpty,
							toastBackgroundColor: _appConfig.primaryColor,
							toastTextColor: _appConfig.onPrimaryColor,
							loadingWidget: const ScheduleServiceSkeleton(),
							contentBuilder: (types) => ScheduleServiceContent(
								l10n: l10n,
								appConfig: _appConfig,
								types: types,
								selected: model.selectedServiceType.value,
								onSelect: model.selectServiceType,
								onOthers: widget.onGoToOthers,
								onNext: () => context.pushScheduleServiceDetails(
									serviceType: model.selectedServiceType.value!
								),
								onHistory: () => context.pushScheduleServiceHistory(),
								onAppointments: () => context.pushScheduleServiceAppointments(),
								onOpenOrders: () => context.pushScheduleServiceOpenOrders(),
								onQuotes: () => context.pushScheduleServiceQuotes(),
								nextRevision: model.nextRevision.value
							)
						)
					)
				);
			}
		);
	}
}
