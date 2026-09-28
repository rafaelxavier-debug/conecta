import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_quote.dart';
import 'package:aride/domain/entities/service_quote_item.dart';
import 'package:aride/domain/entities/service_quote_media.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/dashed_divider.dart';
import 'package:aride/presentation/components/dialogs/signature_dialog.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/pages/schedule_service/quotes/schedule_service_quote_details_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/launch_utils.dart';
import 'package:aride/utils/noop.dart';

class ScheduleServiceQuoteDetailsPage extends StatefulWidget {
	final String quoteId;

	const ScheduleServiceQuoteDetailsPage({
		super.key,
		required this.quoteId
	});

	@override
	State<ScheduleServiceQuoteDetailsPage> createState() => _ScheduleServiceQuoteDetailsPageState();
}

class _ScheduleServiceQuoteDetailsPageState extends State<ScheduleServiceQuoteDetailsPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	Future<Uint8List?> _askSignature(AppLocalizations l10n) {
		return showDialog<Uint8List>(
			context: context,
			builder: (_) => SignatureDialog(title: l10n.signatureDialogTitle)
		);
	}

	Future<String?> _askRefusalNote(AppLocalizations l10n) async {
		final TextEditingController noteController = TextEditingController();
		final String? note = await showDialog<String>(
			context: context,
			builder: (dialogContext) => AlertDialog(
				backgroundColor: AppColors.white,
				title: Text(
					l10n.scheduleServiceQuoteRefuseTitle,
					style: TextStyles.cardHeading()
				),
				content: Column(
					mainAxisSize: MainAxisSize.min,
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Text(l10n.scheduleServiceQuoteRefuseHint, style: TextStyles.meta()),

						SpacerHeights.h12,

						TextField(
							controller: noteController,
							maxLines: 3,
							style: TextStyles.meta(color: AppColors.black),
							decoration: InputDecoration(
								border: OutlineInputBorder(
									borderRadius: BorderRadius.circular(14)
								)
							)
						)
					]
				),
				actions: [
					MainAppButton(
						label: l10n.scheduleServiceAppointmentKeep,
						onPressed: () => Navigator.of(dialogContext).pop(),
						textColor: AppColors.black,
						borderColor: AppColors.inputBorder,
						borderRadius: 24,
						type: MainButtonType.small,
						fontSize: 12,
						width: null
					),

					ValueListenableBuilder<TextEditingValue>(
						valueListenable: noteController,
						builder: (_, TextEditingValue value, __) {
							final String note = value.text.trim();

							return MainAppButton(
								label: l10n.scheduleServiceQuoteRefuseConfirm,
								onPressed: note.isEmpty ? 
									doNothing : 
									() => Navigator.of(dialogContext).pop(note),
								backgroundColor: note.isEmpty ? 
									AppColors.lightGrayFill : 
									AppColors.black,
								textColor: note.isEmpty ? 
									AppColors.textGrey : 
									AppColors.yellow100,
								borderRadius: 24,
								type: MainButtonType.small,
								fontSize: 12,
								width: null
							);
						}
					)
				]
			)
		);

		noteController.dispose();

		return note;
	}

	void _toast(String message) {
		context.showAppToast(
			message,
			ToastConfig(
				backgroundColor: _appConfig.primaryColor,
				textColor: _appConfig.onPrimaryColor
			)
		);
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceQuoteDetailsViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceQuoteDetailsViewModel(),
			onViewModelReady: (model) {
				model
					..getQuoteDetails(widget.quoteId)
					..decisionState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: _appConfig,
							onSuccess: () => _toast(model.isQuoteApproved ?
								l10n.scheduleServiceQuoteApproved :
								l10n.scheduleServiceQuoteRefused)
						);
					})
					..emptySelection.onChange.listen((notification) {
						if (!notification.neu || !context.mounted) return;

						_toast(l10n.scheduleServiceQuoteEmptySelection);
						model.acknowledgeEmptySelection();
					})
					..signatureRequested.onChange.listen((notification) async {
						if (!notification.neu || !context.mounted) return;

						model.acknowledgeSignatureRequest();

						final Uint8List? signature = await _askSignature(l10n);
						if (signature == null) return;

						await model.confirmApproval(signature);
					})
					..refusalNoteRequested.onChange.listen((notification) async {
						if (!notification.neu || !context.mounted) return;

						model.acknowledgeRefusalNoteRequest();

						final String? note = await _askRefusalNote(l10n);
						if (note == null) return;

						await model.confirmRefusal(note);
					});
			},
			builder: (context, model, child) {

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceQuoteDetailsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<ServiceQuote>(
						state: model.quoteState.value,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: const ScheduleServiceStoreSkeleton(),
						contentBuilder: (quote) => _buildContent(quote, model, l10n)
					)
				);
			}
		);
	}

	Widget _buildContent(
		ServiceQuote quote,
		ScheduleServiceQuoteDetailsViewModel model,
		AppLocalizations l10n
	) {
		return Column(
			children: [
				Expanded(
					child: ListView(
						padding: const EdgeInsets.all(16),
						children: [
							_header(quote, l10n),

							if (quote.mechanicNotes.isNotEmpty)
								_textSection(
									l10n.scheduleServiceQuoteMechanicNotes,
									quote.mechanicNotes
								),

							if (quote.clientNotes.isNotEmpty)
								_textSection(
									l10n.scheduleServiceQuoteClientNotes,
									quote.clientNotes
								),

							if (quote.medias.isNotEmpty) _mediaSection(quote, l10n),

							_itemsSection(quote, model, l10n)
						]
					)
				),

				if (quote.isWaitingAnswer) _actionBar(model, l10n)
			]
		);
	}

	Widget _header(ServiceQuote quote, AppLocalizations l10n) {
		return Container(
			margin: const EdgeInsets.only(bottom: 12),
			padding: const EdgeInsets.all(16),
			decoration: BoxDecoration(
				gradient: MarketplaceStyles.bannerGradient,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius)
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Text(
						l10n.scheduleServiceQuoteDetailsTitle.toUpperCase(),
						style: TextStyles.eyebrow(color: AppColors.yellow100)
					),

					SpacerHeights.h8,

					Text(quote.storeName, style: TextStyles.display()),

					if (quote.vehicle.isNotEmpty) ...[
						SpacerHeights.h4,

						Text(
							quote.vehicle,
							style: TextStyles.meta(color: AppColors.textGrey)
						)
					]
				]
			)
		);
	}

	Widget _textSection(String title, String body) {
		return _section(
			children: [
				Text(title.toUpperCase(), style: TextStyles.eyebrow()),

				SpacerHeights.h8,

				Text(body, style: TextStyles.meta(color: AppColors.black))
			]
		);
	}

	Widget _section({ required List<Widget> children }) {
		return Container(
			margin: const EdgeInsets.only(bottom: 12),
			padding: const EdgeInsets.all(16),
			decoration: BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
				boxShadow: MarketplaceStyles.cardShadow
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: children
			)
		);
	}

	Widget _mediaSection(ServiceQuote quote, AppLocalizations l10n) {
		return _section(
			children: [
				Text(
					l10n.scheduleServiceQuoteMedia.toUpperCase(),
					style: TextStyles.eyebrow()
				),

				SpacerHeights.h12,

				for (final ServiceQuoteMedia media in quote.medias)
					Padding(
						padding: const EdgeInsets.only(bottom: 8),
						child: Row(
							children: [
								Icon(
									media.isVideo ? 
										Icons.play_circle_outline : 
										Icons.image_outlined,
									size: 20,
									color: AppColors.black
								),

								SpacerWidths.w12,

								Expanded(
									child: Text(
										media.isVideo ?
											l10n.scheduleServiceQuoteMediaVideo :
											l10n.scheduleServiceQuoteMediaPhoto,
										style: TextStyles.meta(color: AppColors.black)
									)
								),

								MainAppButton(
									label: l10n.scheduleServiceQuoteMediaOpen,
									onPressed: () => LaunchUtils.openUrl(media.url),
									textColor: AppColors.black,
									borderColor: AppColors.inputBorder,
									borderRadius: 24,
									type: MainButtonType.small,
									fontSize: 12,
									width: null
								)
							]
						)
					)
			]
		);
	}

	Widget _itemsSection(
		ServiceQuote quote,
		ScheduleServiceQuoteDetailsViewModel model,
		AppLocalizations l10n
	) {
		return _section(
			children: [
				Text(
					l10n.scheduleServiceQuoteItems.toUpperCase(),
					style: TextStyles.eyebrow()
				),

				if (quote.isWaitingAnswer) ...[
					SpacerHeights.h4,

					Text(l10n.scheduleServiceQuoteItemsHint, style: TextStyles.meta())
				],

				SpacerHeights.h12,

				for (final ServiceQuoteItem item in quote.items)
					_itemRow(item, quote.isWaitingAnswer, model),

				const DashedDivider(),

				SpacerHeights.h12,

				Row(
					children: [
						Text(
							l10n.scheduleServiceQuoteTotal,
							style: TextStyles.cardHeading()
						),

						const Spacer(),

						Text(
							CurrencyUtils.toCurrency(model.approvedTotal),
							style: TextStyles.display(
								color: AppColors.black,
								fontSize: 18
							)
						)
					]
				)
			]
		);
	}

	Widget _itemRow(
		ServiceQuoteItem item,
		bool editable,
		ScheduleServiceQuoteDetailsViewModel model
	) {
		final bool approved = !model.isRefused(item.id);

		return Padding(
			padding: const EdgeInsets.only(bottom: 10),
			child: InkWell(
				onTap: editable ? () => model.toggleItem(item.id) : null,
				child: Row(
					children: [
						Icon(
							editable ?
								(approved ?
									Icons.check_box :
									Icons.check_box_outline_blank) :
								(item.isPart ?
									Icons.settings_outlined :
									Icons.build_outlined),
							size: 22,
							color: approved ? AppColors.black : AppColors.textSecondary
						),

						SpacerWidths.w12,

						Expanded(
							child: Text(
								'${item.quantity}x ${item.description}',
								style: TextStyles.meta(
									color: approved ? AppColors.black : AppColors.textSecondary
								)
							)
						),

						Text(
							CurrencyUtils.toCurrency(item.subtotal),
							style: TextStyles.meta(
								color: approved ? AppColors.black : AppColors.textSecondary
							).copyWith(fontWeight: FontWeight.w600)
						)
					]
				)
			)
		);
	}

	Widget _actionBar(
		ScheduleServiceQuoteDetailsViewModel model,
		AppLocalizations l10n
	) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.all(16),
			decoration: const BoxDecoration(
				color: AppColors.ink,
				borderRadius: BorderRadius.vertical(top: Radius.circular(20))
			),
			child: Row(
				children: [
					Expanded(
						child: MainAppButton(
							label: l10n.scheduleServiceQuoteRefuse,
							onPressed: model.refuse,
							textColor: AppColors.white,
							borderColor: AppColors.white,
							borderRadius: 24,
							type: MainButtonType.large,
							width: null
						)
					),

					SpacerWidths.w12,

					Expanded(
						flex: 2,
						child: MainAppButton(
							label: l10n.scheduleServiceQuoteApprove,
							onPressed: model.approve,
							isLoading: model.isBusy,
							backgroundColor: AppColors.yellow100,
							textColor: AppColors.black,
							borderRadius: 24,
							type: MainButtonType.large,
							width: null
						)
					)
				]
			)
		);
	}
}
