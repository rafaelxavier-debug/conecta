import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ContractStatusBadge extends StatelessWidget {
	final bool isActive;
	final String? label;

	const ContractStatusBadge({
		super.key,
		required this.isActive,
		this.label,
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final String displayText = label ?? (
			isActive
					? l10n.coverageContractStatusActive
					: l10n.coverageContractStatusInactive
		);

		return Container(
			padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
			decoration: BoxDecoration(
				color: isActive
						? AppColors.statusActiveBackground
						: AppColors.footerColor,
				borderRadius: BorderRadius.circular(16),
			),
			child: Row(
				mainAxisSize: MainAxisSize.min,
				children: [
					Text(
						displayText,
						style: TextStyles.caption.copyWith(
							color: AppColors.black,
							fontWeight: FontWeight.w300,
							fontSize: 10,
						),
					),

					SpacerWidths.w6,

					Container(
						width: 10,
						height: 10,
						decoration: BoxDecoration(
							color: isActive ? AppColors.alertGreen : AppColors.grey150,
							shape: BoxShape.circle,
						),
					),
				],
			),
		);
	}
}
