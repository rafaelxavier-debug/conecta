import 'package:flutter/material.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/cards/support_row_card.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/utils/launch_utils.dart';

class AssistanceFragment extends StatefulWidget {
	const AssistanceFragment({ super.key });

	@override
	State<AssistanceFragment> createState() => _AssistanceFragmentState();
}

class _AssistanceFragmentState extends State<AssistanceFragment> {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: AppColors.background,
			body: SafeArea(
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Padding(
							padding: const EdgeInsets.symmetric(
								horizontal: 16,
								vertical: 16
							),
							child: Text(
								AppLocalizations.of(context)!.homeAssistance24h,
								style: TextStyles.title(
									color: AppColors.black
								),
								textAlign: TextAlign.start
							)
						),

						Padding(
							padding: const EdgeInsets.symmetric(
								horizontal: 24,
								vertical: 16
							),
							child: Text(
								AppLocalizations.of(context)!.supportDescription,
								style: TextStyles.bodySmall(
									color: AppColors.black
								),
								textAlign: TextAlign.center
							)
						),

						SupportRowCard(
							title: AppLocalizations.of(context)!.assistanceSupport24h,
							onTap: _openAssistanceBottomSheet
						)
					]
				)
			)
		);
	}

	void _openAssistanceBottomSheet() {
		showModalBottomSheet(
			context: context,
			backgroundColor: Colors.transparent,
			barrierColor: Colors.black.withValues(alpha: .15),
			builder: (context) {
				return SafeArea(
					child: Padding(
						padding: const EdgeInsets.all(16),
						child: Container(
							padding: const EdgeInsets.all(16),
							decoration: BoxDecoration(
								borderRadius: BorderRadius.circular(10)
							),
							child: Column(
								mainAxisSize: MainAxisSize.min,
								children: [
									bottomSheetActionButton(
										label: '${AppLocalizations.of(context)!.assistanceButtonCall} ${StringConstants.phoneAssistance24h}',
										outlined: true,
										onPressed: () {
											Navigator.pop(context);
											LaunchUtils.callPhone(StringConstants.phoneAssistance24h);
										}
									),

									SpacerHeights.h12,

									bottomSheetActionButton(
										label: AppLocalizations.of(context)!.assistanceButtonCancel,
										onPressed: () {
											Navigator.pop(context);
										}
									)
								]
							)
						)
					)
				);
			}
		);
	}

	Widget bottomSheetActionButton({
		required String label,
		required VoidCallback onPressed,
		bool outlined = false
	}) {
		return SizedBox(
			width: double.infinity,
			height: 54,
			child: ElevatedButton(
				onPressed: onPressed,
				style: ElevatedButton.styleFrom(
					backgroundColor: Colors.white,
					foregroundColor: AppColors.black,
					elevation: 3,
					shape: RoundedRectangleBorder(
						borderRadius: BorderRadius.circular(15),
						side: outlined ? 
							BorderSide(
								color: AppColors.primary,
								width: 1.5
							) : 
							BorderSide.none
					)
				),
				child: Text(
					label,
					style: TextStyles.bodyMMedium.copyWith(
						color: AppColors.black
					)
				)
			)
		);
	}
}
