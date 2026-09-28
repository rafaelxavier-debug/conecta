import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';

class ScheduleServiceTypeCard extends StatelessWidget {
	final ServiceType type;
	final bool isSelected;
	final VoidCallback onTap;

	const ScheduleServiceTypeCard({
		super.key,
		required this.type,
		required this.isSelected,
		required this.onTap
	});

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
			onTap: onTap,
			child: AnimatedContainer(
				duration: const Duration(milliseconds: 150),
				curve: Curves.easeOut,
				height: 96,
				decoration: BoxDecoration(
					color: isSelected ? AppColors.yellowTint : AppColors.white,
					borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
					border: Border.all(
						color: isSelected ? AppColors.yellow100 : AppColors.transparent,
						width: 2
					),
					boxShadow: isSelected ? null : MarketplaceStyles.cardShadow
				),
				child: Stack(
					children: [
						Center(
							child: Column(
								mainAxisSize: MainAxisSize.min,
								children: [
									Container(
										width: 38,
										height: 38,
										decoration: BoxDecoration(
											color: isSelected
												? AppColors.yellow100
												: AppColors.yellowTint,
											shape: BoxShape.circle
										),
										child: Icon(
											type.getIcon(),
											size: 20,
											color: AppColors.black
										)
									),

									SpacerHeights.h8,

									Padding(
										padding: const EdgeInsets.symmetric(horizontal: 8),
										child: Text(
											type.name,
											textAlign: TextAlign.center,
											maxLines: 2,
											overflow: TextOverflow.ellipsis,
											style: TextStyles.meta(
												color: AppColors.black
											).copyWith(fontWeight: FontWeight.w600)
										)
									)
								]
							)
						),

						if (isSelected)
							Positioned(
								top: 8,
								right: 8,
								child: Container(
									width: 18,
									height: 18,
									decoration: const BoxDecoration(
										color: AppColors.black,
										shape: BoxShape.circle
									),
									child: const Icon(
										Icons.check,
										size: 12,
										color: AppColors.yellow100
									)
								)
							)
					]
				)
			)
		);
	}
}
