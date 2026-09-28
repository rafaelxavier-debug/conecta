import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/components/cards/contract_information_card.dart';
import 'package:aride/presentation/components/config_based_layout.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/payments/components/contract_informations.dart';
import 'package:aride/presentation/pages/payments/components/invoice_item.dart';
import 'package:aride/presentation/pages/payments/components/vehicle_informations.dart';
import 'package:aride/presentation/pages/payments/payments_viewmodel.dart';
import 'package:aride/presentation/pages/payments/payments_skeleton_page.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class PaymentsPage extends StatefulWidget {
	final Contract contract;
	final Vehicle? vehicle;

	const PaymentsPage({
		super.key,
		required this.contract,
		this.vehicle
	});

	@override
	State<PaymentsPage> createState() => _PaymentsPageState();
}

class _PaymentsPageState extends State<PaymentsPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<PaymentsViewModel>.reactive(
			viewModelBuilder: () => getIt<PaymentsViewModel>(),
			onViewModelReady: (model) {
				model.fetchPayments(widget.contract.contractId);
			},
			builder: (context, model, child) {
				return Scaffold(
					resizeToAvoidBottomInset: true,
					appBar: MainAppBar(
						title: l10n.contractItemPayments,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop(),
					),
					body: SafeArea(
						child: StateHandler<PaymentsScreenData>(
							state: model.screenState.value,
							loadingWidget: const PaymentsSkeletonPage(),
							toastBackgroundColor: AppColors.primary,
							toastTextColor: Colors.white,
							contentBuilder: (data) {
								return _buildContent(
									contract: data.contract,
									invoices: data.invoices,
									model: model
								);
							}
						)
					)
				);
			}
		);
	}

	Widget _buildContent({
		required Contract contract,
		required List<ContractInvoice> invoices,
		required PaymentsViewModel model,
	}) {
		return SingleChildScrollView(
			physics: const ClampingScrollPhysics(),
			child: Padding(
				padding: const EdgeInsets.all(24),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						ConfigBasedLayout(
							appConfig: appConfig,
							aride: _arideHeader(contract),
							motochefe: _motochefeHeader(contract)
						),

						SpacerHeights.h32,

						_creditCard(contract, model),

						SpacerHeights.h16,

						_contractInvoicesList(invoices),

						SpacerHeights.h16,

						Text(
							l10n.paymentsLabelCancelInfo,
							style: TextStyles.bodySmall().copyWith(
								color: AppColors.grey150,
								fontWeight: FontWeight.w500,
								fontSize: 12
							),
							textAlign: TextAlign.center
						)
					]
				)
			)
		);
	}

	Widget _arideHeader(Contract contract) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Padding(
					padding: const EdgeInsets.only(
						bottom: 16.0
					),
					child: Text(
						AppLocalizations.of(context)!.contracts,
						style: TextStyles.subtitle(
							color: AppColors.header
						)
					)
				),

				ContractInformationCard(
					appConfig: appConfig,
					contract: contract,
					showVirtualPlateWidget: false,
					onTapCoverages: () => context.pushCoverage(contract: contract),
					onTapPayments: doNothing
				)
			]
		);
	}

	Widget _motochefeHeader(Contract contract) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				if (widget.vehicle != null)
				VehicleInformations(
					vehicle: widget.vehicle!,
					l10n: l10n
				),

				SpacerHeights.h16,

				Skeleton.ignore(
					child: const Divider()
				),

				ContractInformation(
					contract: contract,
					l10n: l10n,
					validityText:
						'${l10n.contractLabelValidity}: ${contract.termOfContract}'
				)
			]
		);
	}

	Widget _creditCard(Contract contract, PaymentsViewModel model) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Expanded(
							child: Text(
								l10n.paymentsLabelCredit,
								style: TextStyles.bodyMEmphasis
							)
						),

						GestureDetector(
							onTap: () async {
								final result = await context.pushCreditCard(
									contractDefaultCardId: contract.card?.cardId ?? '',
									contractHash: widget.contract.contractId
								);

								if (result == true && mounted) {
									await model.fetchPayments(
										widget.contract.contractId
									);
								}
							},
							child: Text(
								l10n.paymentsLabelExchange,
								style: TextStyles.bodyMEmphasis.copyWith(
									color: AppColors.alertRed,
									fontWeight: FontWeight.bold,
									fontSize: 16
								)
							)
						)
					]
				),

				SpacerHeights.h10,

				Text(
					'${contract.card?.brand ?? ''} ${contract.card?.lastFourDigits ?? ''}',
					style: TextStyles.bodySmall().copyWith(
						color: AppColors.greyCardPayment,
						fontWeight: FontWeight.w500,
						fontSize: 16
					)
				),

				Skeleton.ignore(
					child: Divider(
						color: appConfig.primaryColor,
						thickness: 4
					)
				)
			]
		);
	}

	Widget _contractInvoicesList(List<ContractInvoice> items) {
		return Column(
			spacing: 10,
			children: List.generate(
				items.length,
				(i) {
					final ContractInvoice invoice = items[i];
					final bool isLoading = invoice.id.isEmpty;

					return InvoiceItem(
						contractInvoice: invoice,
						index: i + 1,
						l10n: l10n,
						appConfig: appConfig,
						color: isLoading ? 
							Colors.transparent : 
							null,
						onTap: isLoading ? null : () {
							if (invoice.isPending) {
								_showPendingInvoiceDialog();
							} else if (invoice.isOverdue && widget.vehicle != null) {
								context.pushPaymentsUnprocessedInstallmentPage(
									contract: widget.contract,
									vehicle: widget.vehicle!,
									contractInvoice: invoice
								);
							}
						}
					);
				}
			)
		);
	}

	Future<void> _showPendingInvoiceDialog() {
		return showModalBottomSheet<bool>(
			context: context,
			backgroundColor: Colors.white,
			shape: const RoundedRectangleBorder(
				borderRadius: BorderRadius.vertical(
					top: Radius.circular(16)
				)
			),
			builder: (_) {
				return SafeArea(
					child: IntrinsicHeight(
						child: Padding(
							padding: const EdgeInsets.all(20),
							child: Column(
								children: [
									Container(
										height: 4,
										width: 40,
										margin: const EdgeInsets.only(
											bottom: 20
										),
										decoration: BoxDecoration(
											color: Colors.grey.shade400,
											borderRadius: BorderRadius.circular(2)
										)
									),

									Text(
										l10n.paymentsLabelPendingInstallment,
										textAlign: TextAlign.center,
										style: TextStyles.bodyMEmphasis
									),

									SpacerHeights.h22,

									Text(
										l10n.paymentsLabelProcessingNotConfirmed,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.paymentsLabelOperatorInternalReasons,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.paymentsLabelSuggestContactCardCenter,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h22,

									MainAppButton(
										label: l10n.contractButtonTextUnderstood,
										onPressed: () => Navigator.of(context).pop(),
										textColor: appConfig.onPrimaryColor,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.large,
										backgroundColor: appConfig.primaryColor
									)
								]
							)
						)
					)
				);
			}
		);
	}
}
