import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class PaymentsUndestandProblemPage extends StatefulWidget {
	const PaymentsUndestandProblemPage({ super.key });

	@override
	State<PaymentsUndestandProblemPage> createState() => _PaymentsUndestandProblemPageState();
}

class _PaymentsUndestandProblemPageState extends State<PaymentsUndestandProblemPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			resizeToAvoidBottomInset: true,
			bottomSheet: _buildFooter(),
			appBar: MainAppBar(
				title: l10n.paymentsButtonUnderstandIssue,
				showBackButton: true,
				onBack: () => Navigator.of(context).pop()
			),
			body: SizedBox(
				width: double.infinity,
				height: double.infinity,
				child: SafeArea(
					child: SingleChildScrollView(
						physics: const ClampingScrollPhysics(),
						child: Padding(
							padding: const EdgeInsets.all(24),
							child: Column(
								mainAxisAlignment: MainAxisAlignment.start,
								crossAxisAlignment: CrossAxisAlignment.start,
								children: [
									Text(
										l10n.paymentsLabelWeUnderstandSituation,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h32,

									Text(
										l10n.paymentsLabelWhatHappened,
										textAlign: TextAlign.center,
										style: TextStyles.bodyMEmphasis.copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.bold
										)
									),

									Text(
										l10n.paymentsLabelDebitNotConcludedInfo,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									Text(
										l10n.paymentsLabelManualPaymentRequired,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.paymentsLabelHowToRegularize,
										style: TextStyles.bodyMEmphasis.copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.bold
										)
									),

									Text(
										l10n.paymentsLabelImmediatePixPayment,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.paymentsLabelOperationalRequirement,
										textAlign: TextAlign.start,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.paymentsLabelImportant,
										style: TextStyles.bodyMEmphasis.copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.bold
										)
									),

									Padding(
										padding: const EdgeInsets.only(left: 16.0),
										child: Text(
											'• ${l10n.paymentsLabelCannotTransferOpenInstallmentDetailed}',
											style: TextStyles.bodySmall().copyWith(
												height: 1.4,
												fontSize: 12,
												color: AppColors.black,
												fontWeight: FontWeight.w500
											)
										)
									),

									Padding(
										padding: const EdgeInsets.only(left: 16.0),
										child: Text(
											'• ${l10n.paymentsLabelNextChargesOnCard}',
											style: TextStyles.bodySmall().copyWith(
												height: 1.4,
												fontSize: 12,
												color: AppColors.black,
												fontWeight: FontWeight.w500
											)
										)
									),

									Text(
										l10n.paymentsLabelAvoidCancellationPix,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									)
								]
							)
						)
					)
				)
			)
		);
	}

	Widget _buildFooter() {
		return Container(
			padding: EdgeInsets.only(
				top: 42,
				bottom: 42
			),
			width: double.infinity,
			color: AppColors.lightGrayFill,
			child: Text(
				l10n.paymentsLabelWeAreHereToHelp,
				textAlign: TextAlign.center,
				style: TextStyles.bodySmall().copyWith(
					height: 1.4,
					fontSize: 12,
					color: AppColors.black,
					fontWeight: FontWeight.w500
				)
			)
		);
	}
}
