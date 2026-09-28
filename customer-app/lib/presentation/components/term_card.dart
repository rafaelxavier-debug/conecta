import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

class TermCard extends StatelessWidget {
	final String title;
	final bool isMandatory, isChecked;
	final Function(bool?) onChanged;
	final VoidCallback onTapLink;

	const TermCard({
		super.key,
		required this.title,
		required this.isMandatory,
		required this.isChecked,
		required this.onChanged,
		required this.onTapLink
	});

	@override
	Widget build(BuildContext context) {
		return Container(
			padding: const EdgeInsets.symmetric(
				horizontal: 20,
				vertical: 24
			),
			decoration: BoxDecoration(
				color: AppColors.termCard,
				borderRadius: BorderRadius.circular(16),
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					Row(
						children: [
							Expanded(
								child: Text(
									title, 
									style: TextStyles.h4
								)
							),

							SizedBox(
								height: 24,
								width: 24,
								child: Checkbox(
									value: isChecked,
									onChanged: onChanged,
									activeColor: AppColors.primary,
									checkColor: Colors.black,
									side: BorderSide(
										color: isChecked ? 
											Colors.transparent : 
											Colors.black, 
										width: 1.5
									),
									shape: RoundedRectangleBorder(
										borderRadius: BorderRadius.circular(4)
									)
								)
							)
						]
					),

					SpacerHeights.h12,

					GestureDetector(
						onTap: onTapLink,
						child: Row(
							children: [
								Text(
									AppLocalizations.of(context)!.registerVehicleTermsViewTerm,
									style: TextStyles.bodyMEmphasis.copyWith(
										color: Colors.blue
									)
								),

								SpacerWidths.w6,

								const Icon(
									Icons.open_in_new, 
									color: Colors.blue, 
									size: 18
								),

								if (isMandatory) ...[
									Expanded(
										child: Text(
											AppLocalizations.of(context)!.registerVehicleTermsMandatory,
											textAlign: TextAlign.end,
											style: TextStyles.bodySmall().copyWith(
												color: Colors.blue,
												fontSize: 12,
												fontWeight: FontWeight.w600
											)
										)
									)
								]
							]
						)
					)
				]
			)
		);
	}
}
