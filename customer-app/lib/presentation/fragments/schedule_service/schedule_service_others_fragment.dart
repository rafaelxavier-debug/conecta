import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_others_content.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_others_skeleton.dart';
import 'package:aride/presentation/fragments/schedule_service/schedule_service_others_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceOthersFragment extends StatefulWidget {
	const ScheduleServiceOthersFragment({super.key});

	@override
	State<ScheduleServiceOthersFragment> createState() =>
		_ScheduleServiceOthersFragmentState();
}

class _ScheduleServiceOthersFragmentState
	extends State<ScheduleServiceOthersFragment> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceOthersViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceOthersViewModel(),
			builder: (context, model, child) {
				final AppState<List<ServiceType>> state = model.othersState.value;
				final ServiceType? selected = model.selectedType.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					body: SafeArea(
						child: Column(
							children: [
								Expanded(
									child: StateHandler<List<ServiceType>>(
										state: state,
										emptyMessage: l10n.scheduleServiceEmpty,
										toastBackgroundColor: _appConfig.primaryColor,
										toastTextColor: _appConfig.onPrimaryColor,
										loadingWidget: const ScheduleServiceOthersSkeleton(),
										contentBuilder: (types) => ScheduleServiceOthersContent(
											types: types,
											selected: selected,
											onSelect: model.selectType
										)
									)
								),

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 16),
									child: Column(
										children: [
											MainAppButton(
												label: l10n.scheduleServiceButtonNext,
												onPressed: selected != null
													? () => context.pushScheduleServiceDetails(
														serviceType: selected
													)
													: doNothing,
												backgroundColor: selected != null
													? AppColors.primary
													: AppColors.border,
												textColor: AppColors.black,
												borderRadius: 24,
												type: MainButtonType.large
											),
											
											SpacerHeights.h24
										]
									)
								)
							]
						)
					)
				);
			}
		);
	}
}
