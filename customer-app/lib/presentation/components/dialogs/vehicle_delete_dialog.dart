import 'package:flutter/material.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/custom_divider.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class VehicleDeleteDialog extends StatelessWidget {
	final String vehicleName;
	final VoidCallback onDelete, onCancel;

	const VehicleDeleteDialog({
		super.key,
		required this.vehicleName,
		required this.onDelete,
		required this.onCancel
	});

	@override
	Widget build(BuildContext context) {
		return Dialog(
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(16.0),
			),
			elevation: 0,
			backgroundColor: Colors.white,
			child: Column(
				mainAxisSize: MainAxisSize.min,
				crossAxisAlignment: CrossAxisAlignment.stretch,
				children: [
					Container(
						padding: const EdgeInsets.only(
							top: 24,
							right: 24,
							bottom: 16
						),
						child: Align(
							alignment: Alignment.topRight,
							child: InkWell(
								onTap: onCancel,
								child: const Icon(
									Icons.close,
									color: Colors.black
								)
							)
						)
					),

					const CustomDivider(),

					Container(
						padding: const EdgeInsets.all(24.0),
						child: Column(
							children: [
								Text(
									AppLocalizations.of(context)!.vehicleDeleteDialogDescription(
										vehicleName
									),
									textAlign: TextAlign.center,
									style: TextStyles.bodySmall().copyWith(
										fontSize: 12,
										fontWeight: FontWeight.w500,
										color: AppColors.textDark
									)
								),

								SpacerHeights.h24,

								MainAppButton(
									label: AppLocalizations.of(context)!.vehicleDeleteDialogDeleteButton,
									onPressed: onDelete,
									type: MainButtonType.large,
									backgroundColor: AppColors.primary,
									textColor: Colors.black,
									borderRadius: 30.0,
									fontWeight: FontWeight.bold
								),

								SpacerHeights.h16,

								GestureDetector(
									onTap: onCancel,
									child: Text(
										AppLocalizations.of(context)!.vehicleDeleteDialogCancelButton,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											fontSize: 16,
											fontWeight: FontWeight.w600,
											color: AppColors.primary
										)
									)
								)
							]
						)
					)
				]
			)
		);
	}
}
