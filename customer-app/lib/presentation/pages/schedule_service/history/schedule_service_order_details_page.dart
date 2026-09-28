import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_order_checklist_item.dart';
import 'package:aride/domain/entities/service_order_details.dart';
import 'package:aride/domain/entities/service_order_item.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/dashed_divider.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/marketplace_stripes.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/pages/schedule_service/history/schedule_service_order_details_viewmodel.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_skeleton.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/date_format_utils.dart';

class ScheduleServiceOrderDetailsPage extends StatefulWidget {
	final String serviceOrderId;

	const ScheduleServiceOrderDetailsPage({
		super.key,
		required this.serviceOrderId
	});

	@override
	State<ScheduleServiceOrderDetailsPage> createState() =>
		_ScheduleServiceOrderDetailsPageState();
}

class _ScheduleServiceOrderDetailsPageState
	extends State<ScheduleServiceOrderDetailsPage> {
	late final AppConfig _appConfig;

	@override
	void initState() {
		super.initState();
		_appConfig = GetIt.instance<AppConfig>();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ViewModelBuilder<ScheduleServiceOrderDetailsViewModel>.reactive(
			viewModelBuilder: () => ScheduleServiceOrderDetailsViewModel(),
			onViewModelReady: (model) => model.getOrderDetails(widget.serviceOrderId),
			builder: (context, model, child) {

				return Scaffold(
					backgroundColor: AppColors.background,
					appBar: MainAppBar(
						title: l10n.scheduleServiceOrderDetailsTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => Navigator.of(context).pop()
					),
					body: StateHandler<ServiceOrderDetails>(
						state: model.detailsState.value,
						emptyMessage: l10n.scheduleServiceHistoryEmpty,
						toastBackgroundColor: _appConfig.primaryColor,
						toastTextColor: _appConfig.onPrimaryColor,
						loadingWidget: const ScheduleServiceStoreSkeleton(),
						contentBuilder: (details) => _buildContent(details, l10n)
					)
				);
			}
		);
	}

	Widget _buildContent(ServiceOrderDetails details, AppLocalizations l10n) {
		return ListView(
			padding: const EdgeInsets.all(16),
			children: [
				_buildStatusHeader(details, l10n),

				SpacerHeights.h12,

				if (details.problemDescription.isNotEmpty)
					_buildTextSection(
						l10n.scheduleServiceOrderDetailsProblem,
						details.problemDescription
					),

				if (details.diagnosis.isNotEmpty)
					_buildTextSection(
						l10n.scheduleServiceOrderDetailsDiagnosis,
						details.diagnosis
					),

				if (details.items.isNotEmpty)
					_buildSection(
						children: [
							Text(
								l10n.scheduleServiceOrderDetailsItems.toUpperCase(),
								style: TextStyles.eyebrow()
							),

							SpacerHeights.h12,

							for (final ServiceOrderItem item in details.items)
								_buildItemRow(item),

							SpacerHeights.h4,

							const DashedDivider(),

							SpacerHeights.h12,

							Row(
								children: [
									Text(
										l10n.scheduleServiceOrderDetailsTotal,
										style: TextStyles.cardHeading()
									),

									const Spacer(),

									Text(
										CurrencyUtils.toCurrency(details.totalValue),
										style: TextStyles.display(
											color: AppColors.black,
											fontSize: 18
										)
									)
								]
							)
						]
					),

				if (details.checklist.isNotEmpty)
					_buildSection(
						children: [
							Text(
								l10n.scheduleServiceOrderDetailsChecklist.toUpperCase(),
								style: TextStyles.eyebrow()
							),

							SpacerHeights.h12,

							for (final ServiceOrderChecklistItem item in details.checklist)
								_buildChecklistRow(item)
						]
					)
			]
		);
	}

	Widget _buildStatusHeader(ServiceOrderDetails details, AppLocalizations l10n) {
		return Container(
			decoration: BoxDecoration(
				gradient: MarketplaceStyles.bannerGradient,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius)
			),
			clipBehavior: Clip.antiAlias,
			child: Stack(
				children: [
					const Positioned(
						right: 0,
						top: 0,
						bottom: 0,
						child: MarketplaceStripes(
							height: 110,
							opacity: 0.85
						)
					),

					Padding(
						padding: const EdgeInsets.all(16),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									l10n.scheduleServiceHistoryOrderLabel.toUpperCase(),
									style: TextStyles.eyebrow(
										color: AppColors.yellow100
									)
								),

								SpacerHeights.h8,

								Text(
									l10n.scheduleServiceHistoryDone,
									style: TextStyles.display()
								),

								SpacerHeights.h6,

								Text(
									'${details.storeName} · ${DateFormatUtils.toDateBr(
										details.concludedAt.isNotEmpty ?
											details.concludedAt :
											details.openedAt
									)}',
									style: TextStyles.meta(
										color: AppColors.textGrey
									)
								)
							]
						)
					)
				]
			)
		);
	}

	Widget _buildSection({ required List<Widget> children }) {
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

	Widget _buildTextSection(String title, String body) {
		return _buildSection(
			children: [
				Text(
					title.toUpperCase(),
					style: TextStyles.eyebrow()
				),

				SpacerHeights.h8,

				Text(
					body,
					style: TextStyles.meta(color: AppColors.black)
				)
			]
		);
	}

	Widget _buildItemRow(ServiceOrderItem item) {
		return Padding(
			padding: const EdgeInsets.only(bottom: 10),
			child: Row(
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					Container(
						width: 28,
						height: 28,
						decoration: BoxDecoration(
							color: AppColors.yellowTint,
							borderRadius: BorderRadius.circular(8)
						),
						alignment: Alignment.center,
						child: Text(
							'${item.quantity}x',
							style: TextStyles.badge()
						)
					),

					SpacerWidths.w12,

					Expanded(
						child: Text(
							item.description,
							style: TextStyles.meta(color: AppColors.black)
						)
					),

					Text(
						CurrencyUtils.toCurrency(item.subtotal),
						style: TextStyles.meta(
							color: AppColors.black
						).copyWith(fontWeight: FontWeight.w600)
					)
				]
			)
		);
	}

	Widget _buildChecklistRow(ServiceOrderChecklistItem item) {
		return Padding(
			padding: const EdgeInsets.only(bottom: 10),
			child: Row(
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					Container(
						width: 22,
						height: 22,
						decoration: BoxDecoration(
							color: item.isOk ? AppColors.greenTint : AppColors.lightGrayFill,
							shape: BoxShape.circle
						),
						child: Icon(
							item.isOk ? Icons.check : Icons.remove,
							size: 14,
							color: item.isOk ? AppColors.alertGreen : AppColors.textSecondary
						)
					),

					SpacerWidths.w12,

					Expanded(
						child: Text(
							item.title,
							style: TextStyles.meta(color: AppColors.black)
						)
					),

					Text(
						item.status,
						style: TextStyles.meta()
					)
				]
			)
		);
	}
}
