import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/payments/components/contract_informations.dart';
import 'package:aride/presentation/pages/payments/components/invoice_item.dart';
import 'package:aride/presentation/pages/payments/components/vehicle_informations.dart';
import 'package:aride/presentation/pages/payments/payments_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/di/injection.dart';

class PaymentsUnprocessedInstallmentPage extends StatefulWidget {
	final Contract contract;
	final Vehicle vehicle;
	final ContractInvoice contractInvoice;

	const PaymentsUnprocessedInstallmentPage({
		super.key,
		required this.contract,
		required this.vehicle,
		required this.contractInvoice
	});

	@override
	State<PaymentsUnprocessedInstallmentPage> createState() =>
		_PaymentsUnprocessedInstallmentPageState();
}

class _PaymentsUnprocessedInstallmentPageState
		extends State<PaymentsUnprocessedInstallmentPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	void _handleState(AppState<String> state) {
		if (context.mounted) {
			if (state.isSuccess) {
				Clipboard.setData(
					ClipboardData(
						text: state.data ?? ''
					)
				);

				showSnackBarPix(
					context,
					l10n.paymentsLabelPixCodeCopied
				);
				
				return;
			}

			if (state.isError) {
				showSnackBarPix(
					context,
					state.failure?.message ?? l10n.errorUnexpected
				);

				return;
			}
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<PaymentsViewModel>.reactive(
			viewModelBuilder: () => getIt<PaymentsViewModel>(),
			onViewModelReady: (model) {
				model.pixState.onChange.listen(
					(state) => _handleState(state.neu)
				);
			},
			builder: (context, model, child) {
				return Scaffold(
					resizeToAvoidBottomInset: true,
					appBar: MainAppBar(
						title: l10n.contractItemPayments,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: SingleChildScrollView(
							child: Padding(
								padding: const EdgeInsets.all(24),
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										VehicleInformations(
											vehicle: widget.vehicle,
											l10n: l10n
										),

										const Divider(),
										SpacerHeights.h16,

										ContractInformation(
											contract: widget.contract,
											l10n: l10n,
											validityText:
												'${l10n.contractLabelValidity}: ${widget.contract.termOfContract}'
										),

										SpacerHeights.h16,

										InvoiceItem(
											contractInvoice:
												widget.contractInvoice,
											index: 1,
											l10n: l10n,
											appConfig: appConfig
										),

										SpacerHeights.h22,

										MainAppButton(
											label: l10n.paymentsButtonUnderstandIssue,
											onPressed: () => context.pushPaymentsUnderstandProblem(),
											textColor: appConfig.onPrimaryColor,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.large,
											backgroundColor:appConfig.primaryColor
										),

										SpacerHeights.h16,

										MainAppButton(
											label: l10n.paymentsButtonPayPix,
											isLoading: model.pixState.value.isLoading,
											onPressed: () {
												if (model.pixState.value.isLoading) return;

												model.generatePix(
													widget.contractInvoice.id
												);
											},
											textColor: appConfig.onPrimaryColor,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.large,
											backgroundColor: appConfig.primaryColor
										),

										SpacerHeights.h16,

										MainAppButton(
											label: l10n.paymentsLabelNeedHelp,
											onPressed: () =>
												Navigator.of(context).pop(),
											textColor:
												appConfig.textOutlineButtonColor,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.large,
											backgroundColor: AppColors.white,
											borderColor: appConfig.primaryColor
										)
									]
								)
							)
						)
					)
				);
			}
		);
	}

	void showSnackBarPix(BuildContext context, String message) {
		context.showSnackBar(
			SnackBarConfig(
				behavior: SnackBarBehavior.floating,
				margin: EdgeInsets.zero,
				elevation: 0,
				backgroundColor: AppColors.goldSnackBar,
				content: Row(
					children: [
						Expanded(
							child: Text(
								message,
								style: TextStyles.bodySmall().copyWith(
									fontSize: 14,
									fontWeight: FontWeight.w600,
								),
							),
						),
						GestureDetector(
							onTap: context.hideCurrentSnackBar,
							child: const Icon(
								Icons.close,
								color: Colors.white,
								size: 18
							)
						)
					]
				)
			)
		);
	}
}
