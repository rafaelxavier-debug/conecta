import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/register/vehicle/widgets/invoice_upload_widget.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class _VehicleTypeOption {
	final IconData icon;
	final String title, subtitle;
	final bool isSelected;
	final VoidCallback onTap;

	const _VehicleTypeOption({
		required this.icon,
		required this.title,
		required this.subtitle,
		required this.isSelected,
		required this.onTap
	});
}

class RegisterVehicleStepVehicleType extends StatelessWidget {
	final AppConfig appConfig;
	final GlobalKey<FormState> formKey;
	final bool isNewVehicle, hasInvoice;
	final String? invoiceFilePath;
	final ValueChanged<bool> onVehicleTypeChanged, onHasInvoiceChanged;
	final VoidCallback onTakePhoto, onSelectFile, onViewInvoice, onRemoveInvoice;

	const RegisterVehicleStepVehicleType({
		super.key,
		required this.appConfig,
		required this.formKey,
		required this.isNewVehicle,
		required this.hasInvoice,
		required this.invoiceFilePath,
		required this.onVehicleTypeChanged,
		required this.onHasInvoiceChanged,
		required this.onTakePhoto,
		required this.onSelectFile,
		required this.onViewInvoice,
		required this.onRemoveInvoice
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Form(
			key: formKey,
			child: SingleChildScrollView(
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.center,
					children: [
						SpacerHeights.h16,

						Text(l10n.registerVehicleTypeTitle, style: TextStyles.h4),

						SpacerHeights.h8,

						Text(
							l10n.registerVehicleTypeSubtitle,
							textAlign: TextAlign.center,
							style: TextStyles.bodySmall(color: AppColors.navBarTitle)
						),

						SpacerHeights.h24,

						Align(
							alignment: AlignmentGeometry.bottomLeft,
							child: Text(
								l10n.registerVehicleTypeQuestion,
								style: TextStyles.subtitle(color: AppColors.black)
							)
						),

						SpacerHeights.h12,

						Row(
							children: [
								Expanded(
									child: _buildVehicleTypeCard(
										_VehicleTypeOption(
											icon: Icons.verified_outlined,
											title: l10n.registerVehicleTypeNew,
											subtitle: l10n.registerVehicleTypeNewDesc,
											isSelected: isNewVehicle,
											onTap: () => onVehicleTypeChanged(true)
										)
									)
								),

								Expanded(
									child: _buildVehicleTypeCard(
										_VehicleTypeOption(
											icon: Icons.pedal_bike_outlined,
											title: l10n.registerVehicleTypeUsed,
											subtitle: l10n.registerVehicleTypeUsedDesc,
											isSelected: !isNewVehicle,
											onTap: () => onVehicleTypeChanged(false)
										)
									)
								)
							]
						),

						SpacerHeights.h16,

						_buildHasInvoiceToggle(
							label: l10n.registerVehicleHasInvoice,
							value: isNewVehicle && hasInvoice,
							disabled: !isNewVehicle
						),

						if (!(isNewVehicle && hasInvoice)) ...[
							SpacerHeights.h12,

							_buildNoInvoiceWarning(l10n.registerVehicleNoInvoiceWarning)
						],

						if (isNewVehicle && hasInvoice) ...[
							SpacerHeights.h16,

							InvoiceUploadWidget(
								filePath: invoiceFilePath,
								appConfig: appConfig,
								onTakePhoto: onTakePhoto,
								onSelectFile: onSelectFile,
								onView: onViewInvoice,
								onRemove: onRemoveInvoice
							)
						]
					]
				)
			)
		);
	}

	Widget _buildVehicleTypeCard(_VehicleTypeOption option) {
		return Card(
			elevation: 6,
			color: option.isSelected ? AppColors.yellowCard : AppColors.white,
			shape: RoundedRectangleBorder(
				borderRadius: BorderRadius.circular(15),
				side: BorderSide(
					color: option.isSelected ? appConfig.primaryColor : AppColors.border,
					width: 1.5
				)
			),
			child: InkWell(
				onTap: option.onTap,
				borderRadius: BorderRadius.circular(15),
				child: Padding(
					padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
					child: Column(
						children: [
							Icon(option.icon, size: 28, color: AppColors.navBarTitle),

							SpacerHeights.h8,

							Text(
								option.title,
								style: TextStyles.subtitle(color: AppColors.black)
							),

							Text(
								option.subtitle,
								style: TextStyles.bodySmall(color: AppColors.black)
							)
						]
					)
				)
			)
		);
	}

	Widget _buildHasInvoiceToggle({
		required String label,
		required bool value,
		required bool disabled
	}) {
		return Opacity(
			opacity: disabled ? 0.4 : 1.0,
			child: Container(
				padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
				decoration: BoxDecoration(
					border: Border.all(color: AppColors.border),
					borderRadius: BorderRadius.circular(12)
				),
				child: Row(
					mainAxisAlignment: MainAxisAlignment.spaceBetween,
					children: [
						Text(label, style: TextStyles.bodyMEmphasis),

						Switch(
							value: value,
							onChanged: disabled ? null : onHasInvoiceChanged,
							activeThumbColor: appConfig.primaryColor
						)
					]
				)
			)
		);
	}

	Widget _buildNoInvoiceWarning(String message) {
		return Container(
			width: double.infinity,
			padding: const EdgeInsets.all(16),
			decoration: BoxDecoration(
				color: AppColors.yellowCard,
				borderRadius: BorderRadius.circular(12)
			),
			child: Text(message, style: TextStyles.bodySmall(color: AppColors.black))
		);
	}
}
