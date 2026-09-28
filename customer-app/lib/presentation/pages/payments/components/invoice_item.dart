import 'package:aride/presentation/extensions/contract_invoice_colors_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/oval_container.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';

class InvoiceItem extends StatelessWidget {
	final ContractInvoice contractInvoice;
	final int index;
	final AppLocalizations l10n;
	final AppConfig appConfig;
	final Color? color;
	final VoidCallback? onTap;

	const InvoiceItem({
		super.key,
		required this.contractInvoice,
		required this.index,
		required this.l10n,
		required this.appConfig,
		this.color,
		this.onTap,
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				if (contractInvoice.isOverdue)
					Padding(
						padding: const EdgeInsets.all(8.0),
						child: Column(
							spacing: 24,
							children: [
								OvalContainer(
									width: 48,
									height: 48,
									color: AppColors.brand,
									child: SvgPicture.asset('assets/icons/exclamation.svg'),
								),
								Text(
									l10n.paymentsLabelUnprocessedInstallment,
									style: TextStyles.bodyMEmphasis.copyWith(
										color: AppColors.black,
										height: 1,
										fontWeight: FontWeight.bold,
										fontSize: 16,
									),
								),
								SpacerHeights.h12,
							],
						),
					),
				Container(
					decoration: BoxDecoration(
						color: contractInvoice.resolveBackgroundColor(appConfig, override: color),
						borderRadius: BorderRadius.circular(15),
						border: Border.all(
							color: contractInvoice.resolveBorderColor(appConfig, override: color),
							width: 2,
						),
					),
					child: Column(
						children: [
							Padding(
								padding: const EdgeInsets.all(4.0),
								child: Row(
									spacing: 4,
									children: [
										OvalContainer(
											width: 16,
											height: 16,
											color: contractInvoice.resolveBorderColor(appConfig, override: color),
										),
										Text(
											contractInvoice.status.toUpperCase(),
											style: TextStyles.bodyMRegular.copyWith(
												color: AppColors.black,
												fontWeight: FontWeight.w300,
												fontSize: 10,
											),
											textAlign: TextAlign.center,
										),
									],
								),
							),
							SpacerHeights.h12,
							Text(
								'${l10n.paymentsLabelInvoice} $index - ${contractInvoice.amount}',
								style: TextStyles.h4.copyWith(
									color: contractInvoice.resolveMainColor(appConfig),
								),
								textAlign: TextAlign.center,
							),
							SpacerHeights.h12,
							Text(
								'${l10n.paymentsLabelDueDate} ${contractInvoice.dueAt}',
								style: TextStyles.bodyMRegular.copyWith(
									color: contractInvoice.resolveMainColor(appConfig),
									fontWeight: FontWeight.w400,
									fontSize: 16,
								),
								textAlign: TextAlign.center,
							),
							SpacerHeights.h12,
							_buttonsInvoices(contractInvoice, l10n, context),
						],
					),
				),
			],
		);
	}

	Widget _buttonsInvoices(
		ContractInvoice contractInvoice,
		AppLocalizations l10n,
		BuildContext context,
	) {
		return Column(
			children: [
				if (contractInvoice.isPending)
					Padding(
						padding: const EdgeInsets.only(bottom: 12, left: 12, right: 12),
						child: SizedBox(
							width: MediaQuery.of(context).size.width,
							child: MainAppButton(
								label: l10n.paymentsButtonLearnMore,
								onPressed: onTap!,
								textColor: appConfig.onPrimaryColor,
								borderRadius: appConfig.borderRadius,
								type: MainButtonType.small,
								backgroundColor: appConfig.primaryColor,
								width: null,
							),
						),
					),
				if (contractInvoice.isOverdue && onTap != null)
					Padding(
						padding: const EdgeInsets.only(bottom: 12, left: 12, right: 12),
						child: SizedBox(
							width: MediaQuery.of(context).size.width,
							child: MainAppButton(
								label: l10n.paymentsButtonSeeDetails,
								onPressed: onTap!,
								textColor: appConfig.onPrimaryColor,
								borderRadius: appConfig.borderRadius,
								type: MainButtonType.small,
								backgroundColor: appConfig.primaryColor,
								width: null,
							),
						),
					),
			],
		);
	}
}
