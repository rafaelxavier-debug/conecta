import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/string_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/specification.dart';

class EquipmentSpecificationSection extends StatefulWidget {
	final EquipmentModel equipment;

	const EquipmentSpecificationSection({super.key, required this.equipment});

	@override
	State<EquipmentSpecificationSection> createState() => _EquipmentSpecificationSectionState();
}

class _EquipmentSpecificationSectionState extends State<EquipmentSpecificationSection> {
	String? selectedPower;

	@override
	void initState() {
		super.initState();

		if (widget.equipment.power.isNotEmpty) {
			selectedPower = widget.equipment.power.first;
		}
	}

	@override
	Widget build(BuildContext context) {
		final List<String> powers = widget.equipment.power;
		final List<Specification> specifications = widget.equipment.specification;

		final bool showPowerButtons = powers.isNotEmpty && powers.length > 1;

		final List<Specification> filteredSpecs = showPowerButtons ? 
			specifications.where((spec) {
				if (spec.power.isEmpty) return false;

				return spec.power == selectedPower;
			}).toList() : specifications;

		return Column(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				SpacerHeights.h8,

				Text(
					AppLocalizations.of(context)!.equipmentModelsSpecifications.toUpperCase(),
					style: TextStyles.bodyMedium(
						color: AppColors.textButton,
						fontSize: 16
					)
				),

				SpacerHeights.h8,

				if (showPowerButtons)
					SizedBox(
						width: double.infinity,
						child: Wrap(
							spacing: 12,
							runSpacing: 8,
							alignment: WrapAlignment.start,
							runAlignment: WrapAlignment.start,
							crossAxisAlignment: WrapCrossAlignment.start,
							children: powers.map((p) {
								final bool isSelected = p == selectedPower;

								return ChoiceChip(
									label: Text(
										p,
										style: TextStyles.bodyMedium(
											color: AppColors.textButton,
											fontSize: 12
										)
									),
									selected: isSelected,
									onSelected: (_) => setState(() => selectedPower = p),
									showCheckmark: false,
									selectedColor: AppColors.primary,
									backgroundColor: Colors.transparent,
									side: BorderSide(color: AppColors.primary, width: 2),
									labelPadding: const EdgeInsets.symmetric(horizontal: 2),
									shape: const StadiumBorder()
								);
							}).toList()
						)
					)
				else
					Text(
						selectedPower.orEmpty(),
						style: TextStyles.bodyMedium(
							color: AppColors.textButton,
							fontSize: 16
						)
					),

				SpacerHeights.h4,

				const Divider(),
				
				SpacerHeights.h8,

				Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: filteredSpecs.map((spec) {
						return Padding(
							padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 24.0),
							child: Row(
								crossAxisAlignment: CrossAxisAlignment.start,
								children: [
									const Text('• '),

									Expanded(
										child: Text(
											spec.description,
											style: TextStyles.specificationsList()
										)
									)
								]
							)
						);
					}).toList()
				)
			]
		);
	}
}
