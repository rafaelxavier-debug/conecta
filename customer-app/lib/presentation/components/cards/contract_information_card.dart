import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/domain/entities/contract.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/oval_container.dart';
import 'package:aride/presentation/components/virtual_plate.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ContractInformationCard extends StatelessWidget {
	final AppConfig appConfig;
	final Contract contract;
	final bool showVirtualPlateWidget;
	final VoidCallback onTapPayments, onTapCoverages;

	final ValueNotifier<bool> _isExpanded = ValueNotifier(false);

	ContractInformationCard({
		super.key,
		required this.appConfig,
		required this.contract,
		required this.showVirtualPlateWidget,
		required this.onTapPayments,
		required this.onTapCoverages,
	});

	@override
	Widget build(BuildContext context) {
		return ValueListenableBuilder<bool>(
			valueListenable: _isExpanded,
			builder: (context, expanded, _) {
				return Card(
					color: Colors.white,
					shape: RoundedRectangleBorder(
						borderRadius: BorderRadius.circular(16)
					),
					elevation: 3,
					child: AnimatedContainer(
						duration: const Duration(milliseconds: 200),
						width: double.infinity,
						child: _contractContent(
							expanded,
							AppLocalizations.of(context)!
						)
					)
				);
			}
		);
	}

	Widget _contractContent(bool expanded, AppLocalizations l10n) {
		return Column(
			spacing: 2,
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				if (contract.insuredItem?.licensePlate != null && showVirtualPlateWidget)
				Padding(
					padding: const EdgeInsets.symmetric(
						horizontal: 8.0,
						vertical: 8
					),
					child: VirtualPlate(
						plate:
							contract.insuredItem?.licensePlate ?? '--',
						appConfig: appConfig
					)
				),

				SpacerHeights.h6,

				_contractHeader(l10n),

				_contractTextVehicle(
					contract.insuredItem?.equipmentType ?? '--',
				),
				_contractTextVehicle(
					contract.insuredItem?.model ?? '--',
				),

				_contractValidity(expanded, l10n),

				if (expanded) ...[
					_itemExpanded(
						l10n.contractItemPayments,
						onTap: onTapPayments
					),

					_itemExpanded(
						l10n.contractItemCoverages,
						onTap: onTapCoverages
					),

					SpacerHeights.h8
				]
			]
		);
	}

	Widget _contractHeader(AppLocalizations l10n) {
		return Padding(
			padding: const EdgeInsets.only(left: 16, right: 16),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Row(
						children: [
							Expanded(
								child: Text(
									contract.contractCode,
									style: TextStyles.bodyMMedium.copyWith(
										fontSize: 16,
										fontWeight: FontWeight.w600,
										color: AppColors.black
									)
								)
							),

							Text(
								(contract.isActive ? l10n.enable : l10n.disabled).toUpperCase(),
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 10,
									fontWeight: FontWeight.w300,
									color: AppColors.black
								)
							),

							SpacerWidths.w10,

							OvalContainer(
								width: 16,
								height: 16,
								color: contract.isActive ? 
									AppColors.alertGreen : 
									AppColors.grey150
							)
						]
					),

					if (!showVirtualPlateWidget)
					Padding(
						padding: const EdgeInsets.symmetric(
							vertical: 2
						),
						child: VirtualPlate(
							plate: contract.insuredItem?.licensePlate ?? '--',
							appConfig: appConfig,
							virtualPlateText: true
						)
					)
				]
			)
		);
	}

	Widget _contractTextVehicle(String text) {
		return Padding(
			padding: const EdgeInsets.only(left: 16, right: 16),
			child: Text(
				text,
				style: TextStyles.bodyMRegular.copyWith(
					fontSize: 16,
					fontWeight: FontWeight.w400,
					color: AppColors.black
				)
			)
		);
	}

	Widget _contractValidity(bool expanded, AppLocalizations l10n) {
		return Padding(
			padding: const EdgeInsets.only(left: 16, right: 16),
			child: Row(
				mainAxisAlignment: MainAxisAlignment.spaceBetween,
				children: [
					Expanded(
						child: Text(
							'${l10n.contractLabelValidity}: ${contract.termOfContract}',
							style: TextStyles.bodyMRegular.copyWith(
								fontSize: 10,
								fontWeight: FontWeight.w300,
								color: AppColors.textGrey
							)
						)
					),

					GestureDetector(
						onTap: () => _isExpanded.value = !expanded,
						child: Icon(
							expanded ? 
								Icons.arrow_drop_up : 
								Icons.arrow_drop_down,
							size: 32,
							color: AppColors.black
						)
					)
				]
			)
		);
	}

	Widget _itemExpanded(
		String text, {
		required VoidCallback onTap
	}) {
		return GestureDetector(
			onTap: onTap,
			child: Column(
				children: [
					const Divider(),
					Padding(
						padding: const EdgeInsets.all(6.0),
						child: Text(
							text,
							style: TextStyles.bodyMEmphasis.copyWith(
								fontSize: 16,
								fontWeight: FontWeight.w700,
								color: AppColors.primary
							)
						)
					)
				]
			)
		);
	}
}
