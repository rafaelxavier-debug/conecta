import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/enums/support_type.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

class TrackingContactOverlay extends StatelessWidget {
	final AppConfig appConfig;
	final ValueChanged<SupportType> onContactSelected;
	final VoidCallback onCancel;

	const TrackingContactOverlay({
		super.key,
		required this.appConfig,
		required this.onContactSelected,
		required this.onCancel
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return Positioned.fill(
			child: Stack(
				children: [
					Positioned.fill(
						child: GestureDetector(
							behavior: HitTestBehavior.opaque,
							onTap: onCancel,
							child: const ColoredBox(
								color: AppColors.trackingContactOverlay
							)
						)
					),

					Align(
						alignment: Alignment.bottomCenter,
						child: Container(
							padding: const EdgeInsets.symmetric(vertical: 48),
							child: Row(
								children: [
									SpacerWidths.w48,

									Expanded(
										child: Column(
											mainAxisSize: MainAxisSize.min,
											children: [
												MainAppButton(
													label: l10n.trackingContactWhatsAppMotochefe,
													onPressed: () => onContactSelected(SupportType.whatsapp),
													textColor: appConfig.onPrimaryColor,
													borderRadius: appConfig.borderRadius,
													type: MainButtonType.none,
													backgroundColor: appConfig.primaryColor,
													isLoading: false
												),

												SpacerHeights.h16,

												MainAppButton(
													label: l10n.trackingContactCallMotochefe,
													onPressed: () => onContactSelected(SupportType.phone),
													textColor: appConfig.onPrimaryColor,
													borderRadius: appConfig.borderRadius,
													type: MainButtonType.none,
													backgroundColor: appConfig.primaryColor,
													isLoading: false
												),

												SpacerHeights.h16,

												MainAppButton(
													label: l10n.trackingContactCancel,
													onPressed: onCancel,
													textColor: appConfig.onPrimaryColor,
													borderRadius: appConfig.borderRadius,
													type: MainButtonType.none,
													backgroundColor: AppColors.white,
													isLoading: false,
													borderColor: appConfig.primaryColor
												)
											]
										)
									),

									SpacerWidths.w48
								]
							)
						)
					)
				]
			)
		);
	}
}
