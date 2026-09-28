import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/badge/contract_status_badge.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class ContractInformation extends StatelessWidget {
	final Contract contract;
	final AppLocalizations l10n;
	final String validityText;

	const ContractInformation({
		super.key,
		required this.contract,
		required this.l10n,
		required this.validityText
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			spacing: 8,
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					children: [
						Expanded(
							child: Text(
								'${l10n.contract}: ${contract.contractCode}',
								style: TextStyles.bodySmall().copyWith(
									fontSize: 12,
									fontWeight: FontWeight.w500,
									color: AppColors.black,
								),
								overflow: TextOverflow.ellipsis,
							),
						),
						
						SpacerWidths.w8,

						ContractStatusBadge(isActive: contract.isActive),
					],
				),

				Row(
					mainAxisAlignment: MainAxisAlignment.spaceBetween,
					children: [
						Expanded(
							child: Text(
								validityText,
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 10,
									fontWeight: FontWeight.w300,
									color: AppColors.textGrey
								),
							),
						),
					],
				),
			],
		);
	}
}
