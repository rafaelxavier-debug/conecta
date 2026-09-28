import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/constants/string_constants.dart';
import 'package:aride/domain/entities/available_slot.dart';
import 'package:aride/domain/entities/schedule_service_request.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_monogram.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_extensions.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_summary_contact_option.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_summary_info_card.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_summary_info_note.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_summary_viewmodel.dart';
import 'package:aride/presentation/routes/app_routes.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ScheduleServiceSummaryPage extends StatefulWidget {
	final ServiceType serviceType;
	final Store store;
	final DateTime date;
	final AvailableSlot slot;
	final Vehicle vehicle;
	final String km, observations, customerName, phone, email;

	const ScheduleServiceSummaryPage({
		super.key,
		required this.serviceType,
		required this.store,
		required this.date,
		required this.slot,
		required this.vehicle,
		required this.km,
		required this.observations,
		required this.customerName,
		required this.phone,
		required this.email
	});

	@override
	State<ScheduleServiceSummaryPage> createState() =>
		_ScheduleServiceSummaryPageState();
}

class _ScheduleServiceSummaryPageState extends State<ScheduleServiceSummaryPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceSummaryViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceSummaryViewModel(),
			onViewModelReady: (model) {
				model
					..initialize(widget.phone)
					..submitState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: _appConfig,
							onSuccess: () => _onSubmitSuccess(context)
						);
					});
			},
			builder: (context, model, child) {
				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceSummaryTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: Column(
							children: [
								Expanded(
									child: SingleChildScrollView(
										child: Padding(
											padding: const EdgeInsets.symmetric(horizontal: 16),
											child: _summaryContent(context, model, l10n)
										)
									)
								),

								_submitBar(context, model, l10n)
							]
						)
					)
				);
			}
		);
	}

	Widget _summaryContent(
		BuildContext context,
		ScheduleServiceSummaryViewModel model,
		AppLocalizations l10n
	) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				SpacerHeights.h24,

				Text(
					l10n.scheduleServiceSummaryHeading,
					style: TextStyles.cardHeading()
				),

				SpacerHeights.h16,

				_receiptCard(l10n),

				SpacerHeights.h24,

				Text(
					l10n.scheduleServiceSummaryConfirmationTitle,
					style: TextStyles.cardHeading()
				),

				SpacerHeights.h16,

				_phoneField(model, l10n),

				SpacerHeights.h16,

				_contactOptions(model, l10n),

				SpacerHeights.h16,

				const ScheduleServiceSummaryInfoNote(),

				SpacerHeights.h16,

				_cancelButton(context, l10n),

				SpacerHeights.h16
			]
		);
	}

	Widget _receiptCard(AppLocalizations l10n) {
		return ScheduleServiceSummaryInfoCard(
			header: _receiptHeader(l10n),
			items: [
				ScheduleServiceSummaryInfoItem(
					icon: Icons.calendar_today_outlined,
					label: l10n.scheduleServiceSummaryLabelDate(
						widget.date.scheduleFullDate(l10n)
					)
				),

				ScheduleServiceSummaryInfoItem(
					icon: Icons.access_time_outlined,
					label: l10n.scheduleServiceSummaryLabelTime(widget.slot.time)
				),

				ScheduleServiceSummaryInfoItem(
					icon: Icons.location_on_outlined,
					label: l10n.scheduleServiceSummaryLabelAddress(
						widget.store.address
					)
				)
			]
		);
	}

	Widget _phoneField(
		ScheduleServiceSummaryViewModel model,
		AppLocalizations l10n
	) {
		return TextField(
			controller: model.phoneController,
			keyboardType: TextInputType.phone,
			style: TextStyles.meta(color: AppColors.black).copyWith(fontSize: 14),
			decoration: InputDecoration(
				labelText: l10n.scheduleServiceSummaryWhatsappField,
				labelStyle: TextStyles.meta(),
				hintText: StringConstants.phoneHintMask,
				filled: true,
				fillColor: AppColors.white,
				prefixIcon: const FaIcon(
					FontAwesomeIcons.whatsapp,
					size: 18,
					color: AppColors.black
				),
				border: OutlineInputBorder(
					borderRadius: BorderRadius.circular(14),
					borderSide: const BorderSide(color: AppColors.inputBorder)
				),
				enabledBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(14),
					borderSide: const BorderSide(color: AppColors.inputBorder)
				),
				focusedBorder: OutlineInputBorder(
					borderRadius: BorderRadius.circular(14),
					borderSide: const BorderSide(
						color: AppColors.yellow100,
						width: 2
					)
				)
			)
		);
	}

	Widget _contactOptions(
		ScheduleServiceSummaryViewModel model,
		AppLocalizations l10n
	) {
		return Column(
			children: [
				ScheduleServiceSummaryContactOption(
					icon: const FaIcon(FontAwesomeIcons.whatsapp),
					iconBg: AppColors.primary,
					title: l10n.scheduleServiceSummaryWhatsapp,
					subtitle: l10n.scheduleServiceSummaryWhatsappSubtitle,
					checked: model.notifyByWhatsapp.value,
					onTap: model.toggleWhatsapp
				),

				SpacerHeights.h12,

				ScheduleServiceSummaryContactOption(
					icon: const Icon(Icons.email_outlined),
					iconBg: AppColors.primary,
					title: l10n.scheduleServiceSummaryEmail,
					subtitle: widget.email,
					checked: model.notifyByEmail.value,
					onTap: model.toggleEmail
				)
			]
		);
	}

	Widget _cancelButton(BuildContext context, AppLocalizations l10n) {
		return Center(
			child: TextButton(
				onPressed: () => Navigator.of(context).pop(),
				child: Text(
					l10n.scheduleServiceSummaryButtonCancel,
					style: TextStyles.meta(color: AppColors.black).copyWith(
						fontWeight: FontWeight.w600,
						decoration: TextDecoration.underline
					)
				)
			)
		);
	}

	Widget _receiptHeader(AppLocalizations l10n) {
		return Row(
			children: [
				StoreMonogram(name: widget.store.tradeName, size: 44),

				SpacerWidths.w12,

				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								widget.store.tradeName,
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.cardHeading()
							),

							Text(
								l10n.scheduleServiceSummaryService(widget.serviceType.name),
								maxLines: 1,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.meta()
							)
						]
					)
				)
			]
		);
	}

	Widget _submitBar(
		BuildContext context,
		ScheduleServiceSummaryViewModel model,
		AppLocalizations l10n
	) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.all(16),
			decoration: const BoxDecoration(
				color: AppColors.ink,
				borderRadius: BorderRadius.vertical(
					top: Radius.circular(20)
				)
			),
			child: MainAppButton(
				label: l10n.scheduleServiceSummaryButtonSubmit,
				onPressed: () => _submit(context, model),
				isLoading: model.isBusy,
				backgroundColor: AppColors.yellow100,
				textColor: AppColors.black,
				borderRadius: 24,
				type: MainButtonType.large
			)
		);
	}

	void _onSubmitSuccess(BuildContext context) {
		Navigator.of(context).pushNamedAndRemoveUntil(
			AppRoutes.scheduleServiceSuccess,
			(route) => route.settings.name == AppRoutes.home
		);
	}

	Future<void> _submit(
		BuildContext context,
		ScheduleServiceSummaryViewModel model
	) async {
		final String phone = model.phoneController.text.trim();

		if (phone.isEmpty) {
			ScaffoldMessenger.of(context).showSnackBar(
				SnackBar(
					content: Text(
						AppLocalizations.of(context)!.scheduleServiceSummaryWhatsappRequired
					)
				)
			);

			return;
		}

		final ScheduleServiceRequest request = ScheduleServiceRequest(
			serviceType: widget.serviceType,
			store: widget.store,
			date: widget.date,
			slot: widget.slot,
			vehicle: widget.vehicle,
			km: widget.km,
			observations: widget.observations,
			customerName: widget.customerName,
			notifyByWhatsapp: model.notifyByWhatsapp.value,
			notifyByEmail: model.notifyByEmail.value,
			phone: phone,
			email: widget.email
		);

		await model.submit(request);
	}
}
