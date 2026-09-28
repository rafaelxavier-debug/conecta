import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceOthersContent extends StatelessWidget {
	final List<ServiceType> types;
	final ServiceType? selected;
	final void Function(ServiceType) onSelect;

	const ScheduleServiceOthersContent({
		super.key,
		required this.types,
		required this.selected,
		required this.onSelect
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			padding: const EdgeInsets.symmetric(horizontal: 16),
			child: Column(
				children: [
					SpacerHeights.h16,

					...types.map((type) => Padding(
						padding: const EdgeInsets.only(bottom: 12),
						child: _otherTypeCard(
							type: type,
							isSelected: selected?.id == type.id,
							onTap: () => onSelect(type)
						)
					))
				]
			)
		);
	}

	Widget _otherTypeCard({
		required ServiceType type,
		required bool isSelected,
		required VoidCallback onTap
	}) {
		return GestureDetector(
			onTap: onTap,
			child: AnimatedContainer(
				duration: const Duration(milliseconds: 120),
				width: double.infinity,
				padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
				decoration: BoxDecoration(
					color: isSelected ? AppColors.yellowTint : AppColors.white,
					borderRadius: BorderRadius.circular(14),
					border: Border.all(
						color: isSelected ? AppColors.yellow100 : AppColors.transparent,
						width: 2
					),
					boxShadow: isSelected ? null : MarketplaceStyles.cardShadow
				),
				child: Row(
					children: [
						Container(
							width: 36,
							height: 36,
							decoration: BoxDecoration(
								color: isSelected
									? AppColors.yellow100
									: AppColors.yellowTint,
								shape: BoxShape.circle
							),
							child: Icon(
								type.getIcon(),
								size: 18,
								color: AppColors.black
							)
						),

						SpacerWidths.w12,

						Expanded(
							child: Text(
								type.name,
								style: TextStyles.meta(
									color: AppColors.black
								).copyWith(fontWeight: FontWeight.w600)
							)
						),

						if (isSelected)
							Container(
								width: 20,
								height: 20,
								decoration: const BoxDecoration(
									color: AppColors.black,
									shape: BoxShape.circle
								),
								child: const Icon(
									Icons.check,
									size: 13,
									color: AppColors.yellow100
								)
							)
					]
				)
			)
		);
	}
}
