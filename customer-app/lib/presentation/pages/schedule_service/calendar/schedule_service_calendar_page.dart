import 'dart:async';

import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/session_user.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/store_service.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_widget.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_slots_section.dart';
import 'package:aride/presentation/models/schedule_service_summary_args.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_extensions.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/schedule_service_progress_divider.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_selector.dart';
import 'package:aride/presentation/routes/app_routes.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceCalendarPage extends StatefulWidget {
	final ServiceType? serviceType;
	final Vehicle vehicle;
	final String km, observations;

	const ScheduleServiceCalendarPage({
		super.key,
		this.serviceType,
		required this.vehicle,
		required this.km,
		required this.observations
	});

	@override
	State<ScheduleServiceCalendarPage> createState() =>
		_ScheduleServiceCalendarPageState();
}

class _ScheduleServiceCalendarPageState
	extends State<ScheduleServiceCalendarPage> {
	late final AppConfig _appConfig;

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

	Future<void> _pickStore(
		BuildContext context,
		ScheduleServiceCalendarViewModel model
	) async {
		final Store? result = await context.pushScheduleServiceStore();
		if (result == null) return;

		model.setStore(result);
	}

	Future<void> _goToSummary(
		BuildContext context,
		ScheduleServiceCalendarViewModel model
	) async {
		final Store? store = model.selectedStore.value;
		final AvailableSlot? slot = model.selectedSlot.value;
		if (store == null || slot == null) return;

		final ServiceType serviceType = widget.serviceType ??
			ServiceType(name: AppLocalizations.of(context)!.scheduleServiceDefaultName);

		final SessionUser? user = await model.currentUser();
		if (!context.mounted) return;

		unawaited(
			context.pushScheduleServiceSummary(
				ScheduleServiceSummaryArgs(
					serviceType: serviceType,
					store: store,
					date: model.selectedDate.value,
					slot: slot,
					vehicle: widget.vehicle,
					km: widget.km,
					observations: widget.observations,
					customerName: user?.fullName ?? user?.givenName ?? '',
					phone: user?.phone ?? '',
					email: user?.email ?? ''
				)
			)
		);
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceCalendarViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceCalendarViewModel(),
			builder: (context, model, child) {
				final Store? store = model.selectedStore.value;
				final AvailableSlot? slot = model.selectedSlot.value;

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceCalendarTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => _back(context)
					),
					body: SafeArea(
						child: Column(
							children: [
								Expanded(
									child: SingleChildScrollView(
										child: Padding(
											padding: const EdgeInsets.symmetric(horizontal: 16),
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													SpacerHeights.h24,

													const ScheduleServiceProgressDivider(step: 2, totalSteps: 2),

													SpacerHeights.h24,

													Text(
														l10n.scheduleServiceCalendarDescription,
														style: TextStyles.bodySmall(color: AppColors.black)
													),

													SpacerHeights.h24,

													Text(
														l10n.scheduleServiceCalendarLocal.toUpperCase(),
														style: TextStyles.eyebrow()
													),

													SpacerHeights.h12,

													ScheduleServiceStoreSelector(
														store: store,
														appConfig: _appConfig,
														l10n: l10n,
														onTap: () => _pickStore(context, model)
													),

													if (store != null) ...[
														SpacerHeights.h16,

														if (model.storeServices.value.isNotEmpty) ...[
															_storeServices(model.storeServices.value, l10n),

															SpacerHeights.h16
														],

														ScheduleServiceCalendarWidget(
															selectedDate: model.selectedDate.value,
															onDateSelected: model.selectDate,
															appConfig: _appConfig,
															l10n: l10n
														),

														SpacerHeights.h16,

														ScheduleServiceSlotsSection(
															state: model.slotsState.value,
															selected: slot,
															onSelect: model.selectSlot,
															selectedDate: model.selectedDate.value,
															appConfig: _appConfig,
															l10n: l10n
														)
													],

													SpacerHeights.h24
												]
											)
										)
									)
								),

								_bookingBar(
									l10n,
									store?.tradeName ?? l10n.scheduleServiceCalendarSelectStore,
									slot == null ?
										null :
										'${model.selectedDate.value.scheduleFullDate(l10n)}'
											' · ${slot.time}',
									model.canBook ?
										() => unawaited(_goToSummary(context, model)) :
										null
								)
							]
						)
					)
				);
			}
		);
	}

	Widget _storeServices(List<StoreService> services, AppLocalizations l10n) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(
					l10n.scheduleServiceStoreServicesTitle.toUpperCase(),
					style: TextStyles.eyebrow()
				),

				SpacerHeights.h12,

				Wrap(
					spacing: 8,
					runSpacing: 8,
					children: services
						.map((StoreService service) => _serviceChip(service, l10n))
						.toList()
				)
			]
		);
	}

	Widget _serviceChip(StoreService service, AppLocalizations l10n) {
		return Container(
			padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
			decoration: BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(14),
				boxShadow: MarketplaceStyles.cardShadow
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				mainAxisSize: MainAxisSize.min,
				children: [
					Text(
						service.name,
						style: TextStyles.meta(
							color: AppColors.black
						).copyWith(fontWeight: FontWeight.w600)
					),

					if (service.hasPrice)
						Text(
							'${l10n.scheduleServiceStoreServicesFrom} '
								'${CurrencyUtils.toCurrency(service.basePrice)}',
							style: TextStyles.meta()
						)
				]
			)
		);
	}

	Widget _bookingBar(
		AppLocalizations l10n,
		String storeLabel,
		String? scheduleLabel,
		VoidCallback? onBook
	) {
		final bool canBook = onBook != null;

		return Container(
			width: double.infinity,
			padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
			decoration: const BoxDecoration(
				color: AppColors.ink,
				borderRadius: BorderRadius.vertical(
					top: Radius.circular(20)
				)
			),
			child: Row(
				children: [
					Expanded(
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									storeLabel,
									maxLines: 1,
									overflow: TextOverflow.ellipsis,
									style: TextStyles.meta(
										color: AppColors.white
									).copyWith(fontWeight: FontWeight.w600)
								),

								if (scheduleLabel != null) ...[
									SpacerHeights.h2,

									Text(
										scheduleLabel,
										maxLines: 1,
										overflow: TextOverflow.ellipsis,
										style: TextStyles.meta(
											color: AppColors.yellow100
										)
									)
								]
							]
						)
					),

					SpacerWidths.w12,

					MainAppButton(
						label: l10n.scheduleServiceCalendarBook,
						onPressed: onBook ?? doNothing,
						backgroundColor: canBook ?
							AppColors.yellow100 :
							AppColors.darkBorder,
						textColor: canBook ? AppColors.black : AppColors.textGrey,
						borderRadius: 24,
						type: MainButtonType.large,
						width: 130
					)
				]
			)
		);
	}
}
