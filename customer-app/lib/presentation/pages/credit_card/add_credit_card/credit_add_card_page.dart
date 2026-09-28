import 'package:aride/utils/noop.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/validate_data_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/pages/credit_card/add_credit_card/credit_add_card_viewmodel.dart';
import 'package:aride/presentation/pages/credit_card/components/credit_card_background.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';

import 'package:aride/utils/input_masks.dart';
import 'package:aride/di/injection.dart';

class CreditCardAddPage extends StatefulWidget {
	const CreditCardAddPage({ super.key });

	@override
	State<CreditCardAddPage> createState() => _CreditCardAddPageState();
}

class _CreditCardAddPageState extends State<CreditCardAddPage> {
	late final AppConfig appConfig;

	final GlobalKey<FormState> formKey = GlobalKey<FormState>();

	AppLocalizations get l10n => AppLocalizations.of(context)!;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	Future<void> _submit(CreditAddCardViewModel model) async {
		FocusScope.of(context).unfocus();

		if (!formKey.currentState!.validate()) return;

		await model.addCreditCard(appConfig);

		if (model.addCardState.value.isSuccess && mounted) {
			Navigator.of(context).pop(true);
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<CreditAddCardViewModel>.reactive(
			viewModelBuilder: () => getIt<CreditAddCardViewModel>(),
			onViewModelReady: (model) {
				model
					..addCardState.onChange.listen(
						(state) {
							if (!context.mounted) return;

							context.handleAction(
								state: state.neu,
								appConfig: appConfig,
								onSuccess: () {
									context.showAppToast(
										AppLocalizations.of(context)!.paymentsLabelcreditCardToastAddSuccess,
										ToastConfig(
											backgroundColor: appConfig.primaryColor,
											textColor: appConfig.onPrimaryColor
										)
									);
								}
							);
						}
					)
					..zipCodeState.onChange.listen(
						(state) {
							if (!context.mounted) return;

							context.handleAction(
								state: state.neu,
								appConfig: appConfig,
								onSuccess: () { doNothing(); }
							);
						}
					);
			},
			builder: (context, model, _) {
				return Scaffold(
					appBar: MainAppBar(
						title: l10n.creditCardLabelChangeCard,
						showBackButton: true,
						onBack: () => Navigator.of(context).pop()
					),
					body: SafeArea(
						child: _buildForm(model)
					)
				);
			}
		);
	}

	Widget _buildForm(CreditAddCardViewModel model) {
		return LayoutBuilder(
			builder: (context, constraints) {
				return SingleChildScrollView(
					child: ConstrainedBox(
						constraints: BoxConstraints(
							minHeight: constraints.maxHeight
						),
						child: IntrinsicHeight(
							child: Padding(
								padding: const EdgeInsets.all(24),
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										Text(
											l10n.creditCardLabelCards,
											style: TextStyles.subtitle(
												color: AppColors.black
											)
										),

										_creditCard(model),

										Form(
											key: formKey,
											child: Column(
												spacing: 16,
												children: [
													_cardNumberField(model),
													_cardNameField(model),

													Row(
														spacing: 16,
														children: [
															Expanded(
																child: _validityField(model)
															),

															Expanded(
																child: _cvvField(model)
															)
														]
													),

													_buildCheckboxTaxAddress(model),

													if (!model.useTaxAddress)
													_buildFormAddress(model),
												]
											)
										),

										const Spacer(),

										MainAppButton(
											label: l10n.creditCardButtonAdd,
											onPressed: () => _submit(model),
											textColor: appConfig.onPrimaryColor,
											borderRadius: appConfig.borderRadius,
											type: MainButtonType.large,
											backgroundColor: appConfig.primaryColor,
											isLoading: model.addCardState.value.isLoading,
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

	Widget _creditCard(CreditAddCardViewModel model) {
		return Padding(
			padding: const EdgeInsets.all(16.0),
			child: CreditCardBackground(
				imagePath: 'assets/credit_card/black_card.png',
				child: Padding(
					padding: const EdgeInsets.all(20),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							if (model.brand.isNotEmpty)
							Image.asset(
								model.brandAsset,
								height: 32
							),

							SpacerHeights.h10,

							Text(
								model.cardNumberController.text,
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 16,
									fontWeight: FontWeight.w400,
									color: AppColors.white,
									letterSpacing: 2
								)
							),

							const Spacer(),

							Column(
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
													model.cardNameController.text,
													maxLines: 2,
													style: TextStyles.bodyMRegular.copyWith(
														fontSize: 16,
														fontWeight: FontWeight.w400,
														color: AppColors.white
													)
												)
											),

											Text(
												model.validityController.text,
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
						]
					)
				)
			)
		);
	}

	Widget _cardNumberField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.cardNumberController,
			keyboardType: TextInputType.number,
			inputFormatters: [MaskUtils.cardNumber],
			label: l10n.creditCardLabelCardNumber,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			prefixIcon: Padding(
				padding: const EdgeInsets.only(
					left: 16,
					right: 8
				),
				child: SvgPicture.asset('assets/icons/credit_card.svg')
			),
			validator: (value) {
				if (value == null || value.isEmpty) {
					return l10n.creditCardLabelFillCardNumber;
				}

				return null;
			}
		);
	}

	Widget _cardNameField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.cardNameController,
			keyboardType: TextInputType.name,
			label: l10n.creditCardLabelCardName,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateCardName(value)
		);
	}

	Widget _validityField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.validityController,
			keyboardType: TextInputType.number,
			inputFormatters: [MaskUtils.cardMonthYear],
			label: l10n.creditCardLabelValidity,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateCardExpiry(value)
		);
	}

	Widget _cvvField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.cvvController,
			keyboardType: TextInputType.number,
			inputFormatters: [MaskUtils.cvv],
			obscureText: true,
			label: l10n.creditCardLabelFillCvv,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) {
				if (value == null || value.isEmpty) {
					return l10n.creditCardLabelFillCvv;
				}
				
				return null;
			}
		);
	}

	Widget _buildCheckboxTaxAddress(CreditAddCardViewModel model) {
		return Row(
			children: [
				SizedBox(
					height: 24,
					width: 24,
					child: Checkbox(
						value: model.useTaxAddress,
						onChanged: model.setUseTaxAddress,
						activeColor: Theme.of(context).colorScheme.primary,
						checkColor: AppColors.white,
						side: const BorderSide(
							color: AppColors.textGrey,
							width: 1.5
						)
					)
				),

				SpacerWidths.w8,

				Expanded(
					child: Text(
						l10n.creditCardLabelUseTaxAddress,
						style: TextStyles.caption.copyWith(
							fontWeight: FontWeight.w300,
							color: AppColors.black,
							fontSize: 11
						)
					)
				)
			]
		);
	}

	Widget _buildFormAddress(CreditAddCardViewModel model) {	
		const double widgetWidthSpace = 1.8;
		final double size = MediaQuery.of(context).size.width / widgetWidthSpace;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			spacing: 16,
			children: [
				Text(
					l10n.creditCardLabelTaxAddress,
					textAlign: TextAlign.left,
					style: TextStyles.subtitle(
						color: AppColors.black
					)
				),

				_zipCodeField(model),

				Row(
					spacing: 16,
					children: [
						SizedBox(
							width: size,
							child: _streetField(model)
						),

						Expanded(
							child: _numberField(model)
						)
					]
				),

				Row(
					spacing: 16,
					children: [
						SizedBox(
							width: size,
							child: _neighborhoodField(model)
						),

						Expanded(
							child: _complementField(model)
						)
					]
				),

				Row(
					spacing: 16,
					children: [
						SizedBox(
							width: size,
							child: _cityField(model)
						),

						Expanded(
							child: _ufField(model)
						)
					]
				),

				SpacerHeights.h16
			]
		);
	}

	Widget _zipCodeField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.zipCodeController,
			keyboardType: TextInputType.number,
			inputFormatters: [MaskUtils.zipCode],
			label: l10n.creditCardAddressLabelZipCode,
			suffixIcon: Icon(Icons.search),
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateZipCode(value)
		);
	}

	Widget _streetField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.streetController,
			keyboardType: TextInputType.text,
			label: l10n.creditCardAddressLabelStreet,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateStreetName(value)
		);
	}

	Widget _numberField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.numberController,
			keyboardType: TextInputType.number,
			label: l10n.creditCardAddressLabelNumber,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateNumber(value)
		);
	}

	Widget _neighborhoodField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.neighborhoodController,
			keyboardType: TextInputType.text,
			label: l10n.creditCardAddressLabelNeighborhood,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateNeighborhood(value)
		);
	}

	Widget _complementField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.complementController,
			keyboardType: TextInputType.text,
			label: l10n.creditCardAddressLabelComplement,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
		);
	}

	Widget _cityField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.cityController,
			keyboardType: TextInputType.text,
			label: l10n.creditCardAddressLabelCity,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateCityName(value)
		);
	}

	Widget _ufField(CreditAddCardViewModel model) {
		return MainTextFormField(
			controller: model.ufController,
			keyboardType: TextInputType.number,
			label: l10n.creditCardAddressLabelUF,
			labelColor: AppColors.navBarTitle,
			borderRadius: appConfig.borderRadius,
			validator: (value) => context.validateUF(value)
		);
	}
}
