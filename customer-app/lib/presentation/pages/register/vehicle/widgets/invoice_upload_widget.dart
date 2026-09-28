import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/dashed_border_painter.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';

class InvoiceUploadWidget extends StatelessWidget {
	final String? filePath;
	final AppConfig appConfig;
	final VoidCallback onTakePhoto, onSelectFile, onView, onRemove;

	const InvoiceUploadWidget({
		super.key,
		required this.filePath,
		required this.appConfig,
		required this.onTakePhoto,
		required this.onSelectFile,
		required this.onView,
		required this.onRemove
	});

	String get _fileName {
		if (filePath == null) {
			return '';
		}

		return filePath?.split('/').last ?? '';
	}

	bool get _isPdf => filePath?.toLowerCase().endsWith('.pdf') ?? false;

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		if (filePath != null) {
			return Container(
				width: double.infinity,
				padding: const EdgeInsets.all(16),
				decoration: BoxDecoration(
					color: AppColors.white,
					border: Border.all(color: AppColors.border),
					borderRadius: BorderRadius.circular(12)
				),
				child: _buildSelected(l10n)
			);
		}

		return CustomPaint(
			painter: DashedBorderPainter(
				color: AppColors.border,
				borderRadius: 12
			),
			child: Container(
				width: double.infinity,
				padding: const EdgeInsets.all(16),
				decoration: BoxDecoration(
					color: AppColors.lightGrayFill,
					borderRadius: BorderRadius.circular(12)
				),
				child: _buildEmpty(l10n)
			)
		);
	}

	Widget _buildSelected(AppLocalizations l10n) {
		return Column(
			children: [
				Row(
					children: [
						Icon(
							_isPdf ? 
								Icons.picture_as_pdf_outlined : 
								Icons.image_outlined,
							color: AppColors.navBarTitle,
							size: 28
						),

						SpacerWidths.w10,

						Expanded(
							child: Text(
								_fileName,
								overflow: TextOverflow.ellipsis,
								style: TextStyles.bodySmall(color: AppColors.navBarTitle)
							),
						),

						Container(
							padding: const EdgeInsets.symmetric(
								horizontal: 10,
								vertical: 4,
							),
							decoration: BoxDecoration(
								color: AppColors.alertGreen.withAlpha(30),
								borderRadius: BorderRadius.circular(20)
							),
							child: Text(
								l10n.registerVehicleInvoiceCompleted,
								style: TextStyles.bodySmall(color: AppColors.alertGreen)
							)
						)
					]
				),

				const Divider(height: 24),

				Row(
					children: [
						GestureDetector(
							onTap: onView,
							child: Row(
								children: [
									Icon(
										Icons.remove_red_eye_outlined,
										size: 18,
										color: AppColors.navBarTitle
									),

									SpacerWidths.w4,

									Text(
										l10n.registerVehicleInvoiceView,
										style: TextStyles.bodySmall(
											color: AppColors.navBarTitle
										)
									)
								]
							)
						),

						const Spacer(),

						GestureDetector(
							onTap: onRemove,
							child: Row(
								children: [
									Icon(
										Icons.delete_outline,
										size: 18,
										color: AppColors.alertRed
									),

									SpacerWidths.w4,

									Text(
										l10n.registerVehicleInvoiceRemove,
										style: TextStyles.bodySmall(
											color: AppColors.alertRed
										)
									)
								]
							)
						)
					]
				)
			]
		);
	}

	Widget _buildEmpty(AppLocalizations l10n) {
		return Column(
			children: [
				Text(
					l10n.registerVehicleInvoiceTitle,
					style: TextStyles.bodyMEmphasis
				),

				SpacerHeights.h8,

				Text(
					l10n.registerVehicleInvoiceSubtitle,
					textAlign: TextAlign.center,
					style: TextStyles.bodySmall(color: AppColors.navBarTitle)
				),

				SpacerHeights.h16,

				MainAppButton(
					label: l10n.registerVehicleInvoiceTakePhoto,
					onPressed: onTakePhoto,
					textColor: AppColors.black,
					borderRadius: appConfig.borderRadius,
					borderColor: appConfig.primaryColor,
					type: MainButtonType.large
				),

				SpacerHeights.h12,

				MainAppButton(
					label: l10n.registerVehicleInvoiceSelectFile,
					onPressed: onSelectFile,
					textColor: AppColors.black,
					borderRadius: appConfig.borderRadius,
					borderColor: appConfig.primaryColor,
					type: MainButtonType.large
				),

				SpacerHeights.h12,

				Text(
					l10n.registerVehicleInvoiceFormats,
					textAlign: TextAlign.center,
					style: TextStyles.bodySmall(color: AppColors.divider)
				)
			]
		);
	}
}
