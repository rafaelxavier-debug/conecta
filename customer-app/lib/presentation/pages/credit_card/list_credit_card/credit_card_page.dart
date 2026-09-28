import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get_it/get_it.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/credit_card/credit_card_info.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/oval_container.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/pages/credit_card/components/credit_card_background.dart';
import 'package:aride/presentation/pages/credit_card/components/credit_card_item.dart';
import 'package:aride/presentation/pages/credit_card/list_credit_card/credit_card_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/di/injection.dart';

class CreditCardPage extends StatefulWidget {
	final String? contractDefaultCardId;
	final String contractHash;

	const CreditCardPage({ 
		super.key, 
		this.contractDefaultCardId, 
		required this.contractHash,
	});

	@override
	State<CreditCardPage> createState() => _CreditCardPageState();
}

class _CreditCardPageState extends State<CreditCardPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<CreditCardViewModel>.reactive(
			viewModelBuilder: () => getIt<CreditCardViewModel>(),
			onViewModelReady: (model) {
				model
					..fetchCreditCards(
						defaultCardId: widget.contractDefaultCardId
					)
					..deleteState.onChange.listen(
						(state) {
							if (!context.mounted) return;

							context.handleAction(
								state: state.neu,
								appConfig: appConfig,
								onSuccess: () {
									_showSnackBar(context, l10n.creditCardLabelDeleted);
								},
								onError: () {
									_showSnackBar(context, l10n.creditCardLabelDeleteError);
								}
							);
						}
					)
					..setDefaultState.onChange.listen(
						(state) {
							if (!context.mounted) return;

							context.handleAction(
								state: state.neu,
								appConfig: appConfig,
								onSuccess: () {
									_showSnackBar(context, l10n.creditCardLabelChangedCardSuccess);
									Navigator.of(context).pop(true);
								},
								onError: () {
									_showSnackBar(context, l10n.creditCardLabelChangeError);
								}
							);
						}
					);
			},
			builder: (context, model, child) {
				final AppState<List<CreditCardInfo>> state = model.creditCardsState.value;
				final bool isBlockingLoading = model.setDefaultState.value.isLoading || 
					model.deleteState.value.isLoading;

				return Scaffold(
					resizeToAvoidBottomInset: true,
					appBar: MainAppBar(
						title: l10n.creditCardLabelChangeCard,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						bottom: false,
						child: Stack(
							children: [
								StateHandler<List<CreditCardInfo>>(
									state: state,
									loadingWidget: Skeletonizer(
										enabled: true,
										child: _buildContent(
											model,
											l10n,
											List.generate(
												3,
												(_) => CreditCardInfo()
											)
										)
									),
									toastBackgroundColor: AppColors.primary,
									toastTextColor: Colors.white,
									contentBuilder: (data) {
										return _buildContent(model, l10n, data);
									}
								),

								if (isBlockingLoading)
								Positioned.fill(
									child: AbsorbPointer(
										absorbing: true,
										child: Container(
											color: Colors.black.withValues(alpha: 0.25),
											alignment: Alignment.center,
											child: const CircularProgressIndicator()
										)
									)
								)
							]
						)
					)
				);
			}
		);
	}

	void _showSnackBar(BuildContext context, String message) {
		context.showSnackBar(
			SnackBarConfig(
				behavior: SnackBarBehavior.floating,
				margin: EdgeInsets.zero,
				elevation: 0,
				backgroundColor: appConfig.primaryColor,
				content: Row(
					children: [
						Icon(
							Icons.check_circle_outline,
							color: AppColors.black,
							size: 18
						),

						SpacerWidths.w18,

						Expanded(
							child: Text(
								message,
								style: TextStyles.bodySmall().copyWith(
									fontSize: 14,
									fontWeight: FontWeight.w600,
									color: AppColors.black
								)
							)
						),

						GestureDetector(
							onTap: context.hideCurrentSnackBar,
							child: const Icon(
								Icons.close,
								color: AppColors.black,
								size: 18
							)
						)
					]
				)
			)
		);
	}

	Widget _buildContent(
		CreditCardViewModel model,
		AppLocalizations l10n,
		List<CreditCardInfo> creditCards
	) {
		return LayoutBuilder(
			builder: (context, constraints) {
				final bool isSettingDefault = model.setDefaultState.value.isLoading;

				return SingleChildScrollView(
					child: ConstrainedBox(
						constraints: BoxConstraints(
							minHeight: constraints.maxHeight - 48
						),
						child: IntrinsicHeight(
							child: Padding(
								padding: const EdgeInsets.all(24),
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										Text(
											l10n.creditCardLabelCards,
											textAlign: TextAlign.start,
											style: TextStyles.subtitle(
												color: AppColors.black
											)
										),

										SpacerHeights.h12,

										if (model.selectedCard.value != null)
										_selectedCard(model.selectedCard.value!),

										SpacerHeights.h12,

										Column(
											children: [
												for (var item in creditCards)
													CreditCardItem(
														appConfig: appConfig,
														cardInfo: item,
														isSelected: item.id ==
															model.selectedCard.value?.id,
														brandIcon: Image.asset(
															item.brandAsset,
															width: 36,
														),
														onSet: (isSettingDefault || item.id == model.selectedCard.value?.id) ? 
															null : 
															() {
																model.setAsDefault(
																	contractHash: widget.contractHash,
																	cardId: item.id,
																);
															},
														onRemove: () => _showDialog(model, item.id)
													)
											]
										),

										const Spacer(),

										Padding(
											padding: const EdgeInsets.only(top: 12.0),
											child: MainAppButton(
												label: l10n.creditCardLabelAddNewCard,
												onPressed: () async {
													final dynamic addedCard =
														await context.pushCreditCardAdd();

													if (addedCard is bool &&
														addedCard == true
													) {
														await model.fetchCreditCards();
													}
												},
												textColor: 
												appConfig.textOutlineButtonColor,												
												borderRadius: appConfig.borderRadius,
												type: MainButtonType.none,
												borderColor: appConfig.primaryColor
											)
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

	Widget _selectedCard(CreditCardInfo selectedCard) {
		return CreditCardBackground(
			imagePath: 'assets/credit_card/black_card.png',
			child: Padding(
				padding: const EdgeInsets.all(20),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Image.asset(
							selectedCard.brandAsset,
							width: 36
						),

						SpacerHeights.h16,

						Text(
							'****  ****  ****  ${selectedCard.lastFourDigits.replaceAll('*', '')}',
							style: const TextStyle(
								color: Colors.white,
								fontSize: 22,
								fontWeight: FontWeight.bold
							)
						),

						const Spacer(),

						Container(
							alignment: Alignment.bottomRight,
							child: Column(
								crossAxisAlignment: CrossAxisAlignment.end,
								children: [
									Text(
										l10n.creditCardLabelExpiresOn.toUpperCase(),
										style: TextStyles.bodyMRegular.copyWith(
											fontSize: 10,
											fontWeight: FontWeight.w400,
											color: AppColors.white
										)
									),

									SpacerHeights.h4,

									Row(
										children: [
											Expanded(
												child: Text(
													selectedCard.holderName,
													style: TextStyles.bodyMRegular.copyWith(
														fontSize: 16,
														fontWeight: FontWeight.w400,
														color: AppColors.white
													)
												)
											),

											Text(
												selectedCard.expiration,
												style: TextStyles.bodyMRegular.copyWith(
													fontSize: 16,
													fontWeight: FontWeight.w400,
													color: AppColors.white
												)
											)
										]
									)
								]
							)
						)
					]
				)
			)
		);
	}

	Future<void> _showDialog(CreditCardViewModel model, String cardId) {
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
										margin: const EdgeInsets.only(bottom: 20),
										decoration: BoxDecoration(
											color: Colors.grey.shade400,
											borderRadius: BorderRadius.circular(2)
										)
									),

									SpacerHeights.h16,

									OvalContainer(
										width: 40,
										height: 40,
										color: AppColors.alertRed.withValues(
											alpha: 0.5
										),
										child: SvgPicture.asset(
											'assets/icons/delete.svg',
											colorFilter: ColorFilter.mode(
												AppColors.black,
												BlendMode.srcIn
											)
										)
									),

									SpacerHeights.h16,

									Text(
										l10n.creditCardLabelDeleteConfirmation,
										textAlign: TextAlign.center,
										style: TextStyles.bodyMEmphasis
									),

									SpacerHeights.h16,

									MainAppButton(
										label: l10n.creditCardButtonDeleteCard,
										onPressed: () {
											Navigator.of(context).pop();
											model.deleteCreditCard(cardId);
										},
										textColor: appConfig.onPrimaryColor,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.large,
										backgroundColor: appConfig.primaryColor
									),

									SpacerHeights.h16,

									MainAppButton(
										label: l10n.creditCardButtonCancel,
										onPressed: () =>
											Navigator.of(context).pop(),
										textColor: appConfig.textOutlineButtonColor,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.large,
										backgroundColor: AppColors.white,
										borderColor: appConfig.primaryColor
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
