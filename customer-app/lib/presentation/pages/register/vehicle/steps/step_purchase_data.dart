import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/entities/store.dart';

import 'package:aride/presentation/components/main/main_dropdown_search.dart';
import 'package:aride/presentation/components/main/main_text_form_field.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/utils/currency_utils.dart';
import 'package:aride/utils/input_masks.dart';

class RegisterVehicleStepPurchaseData extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final TextEditingController purchaseDateController, valueController;
	final List<Store> stores;
	final Store? selectedStore;
	final bool storeLockedByInvoice;
	final ValueChanged<Store?> onStoreChanged;
	final bool Function(Store, String) storeFilterFn;

	const RegisterVehicleStepPurchaseData({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.purchaseDateController,
		required this.valueController,
		required this.stores,
		required this.onStoreChanged,
		required this.storeFilterFn,
		this.selectedStore,
		this.storeLockedByInvoice = false,
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Form(
			key: formKey,
			child: SingleChildScrollView(
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						SpacerHeights.h16,

						Text(
							l10n.registerVehiclePurchaseTitle,
							style: TextStyles.subtitle(color: AppColors.black)
						),

						SpacerHeights.h8,

						Text(
							l10n.registerVehiclePurchaseSubtitle,
							style: TextStyles.bodySmall(color: AppColors.black)
						),

						const Divider(height: 28),

						MainTextFormField(
							controller: purchaseDateController,
							label: l10n.registerVehiclePurchaseDate,
							labelColor: AppColors.navBarTitle,
							hintText: l10n.registerVehiclePurchaseDateHint,
							keyboardType: TextInputType.datetime,
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.next,
							inputFormatters: [MaskUtils.birthDate],
							validator: (value) => (value == null || value.isEmpty) ? 
								l10n.registerVehicleValidatorEmptyDate : 
								null
						),

						SpacerHeights.h16,

						MainTextFormField(
							controller: valueController,
							label: l10n.registerVehicleInputValue,
							labelColor: AppColors.navBarTitle,
							hintText: l10n.registerVehicleHintValue,
							keyboardType: const TextInputType.numberWithOptions(decimal: true),
							borderRadius: appConfig.borderRadius,
							cursorColor: appConfig.primaryColor,
							textInputAction: TextInputAction.done,
							inputFormatters: [CurrencyUtils.getInputFormmater()],
							validator: (value) => (value == null || value.isEmpty) ? 
								l10n.registerVehicleValidatorEmptyValue : 
								null
						),

						SpacerHeights.h16,

						MainDropdownSearch<Store>(
							appConfig: appConfig,
							label: l10n.registerVehicleStoreLabel,
							hintText: l10n.registerVehicleStoreHint,
							searchHintText: l10n.registerVehicleStoreSearchHint,
							emptyText: l10n.registerVehicleStoreNotFound,
							items: stores,
							filterFn: storeFilterFn,
							selectedItem: selectedStore,
							compareFn: (a, b) => a.id == b.id,
							onSelected: onStoreChanged,
							dropdownBuilder: (_, store) => _buildSelectedStore(store),
							itemBuilder: (_, store, isDisabled, isSelected) =>
								_buildStoreItem(store),
							ignoring: storeLockedByInvoice,
						),

						SpacerHeights.h16,
					],
				),
			),
		);
	}

	Widget _buildSelectedStore(Store? store) {
		if (store == null) return const SizedBox.shrink();

		final Color textColor = storeLockedByInvoice ? AppColors.textGrey : AppColors.black;

		return Row(
			children: [
				Expanded(
					child: Text(
						store.address.isNotEmpty
							? '${store.tradeName} - ${store.address}'
							: store.tradeName,
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
						style: TextStyles.bodySmall().copyWith(color: textColor),
					),
				),
			],
		);
	}

	Widget _buildStoreItem(Store store) => Padding(
		padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
		child: Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(
					store.tradeName,
					style: TextStyles.bodySmall().copyWith(
						color: AppColors.black,
						fontWeight: FontWeight.bold,
					),
				),

				if (store.address.isNotEmpty)
				Text(
					store.address,
					style: TextStyles.caption.copyWith(
						color: AppColors.black,
						fontWeight: FontWeight.w300,
					),
				),
			],
		),
	);

}
