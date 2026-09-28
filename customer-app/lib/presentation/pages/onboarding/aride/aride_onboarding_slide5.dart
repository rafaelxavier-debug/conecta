import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class ArideOnboardingSlide5 extends StatelessWidget {
	final String image, title;
	final List<Map<String, dynamic>> items;
	final VoidCallback onTap;
	final AppConfig appConfig;

	const ArideOnboardingSlide5({
		super.key,
		required this.image,
		required this.title,
		required this.items,
		required this.onTap,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		return Column(
			children: [
				Image.asset(
					image,
					width: double.infinity,
					fit: BoxFit.cover,
					alignment: Alignment.center
				),

				Expanded(
					child: SingleChildScrollView(
						physics: const ClampingScrollPhysics(),
						padding: const EdgeInsets.only(bottom: 16),
						child: Column(
							children: [
								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: Text(
										title,
										style: TextStyles.h2.copyWith(
											fontSize: 24,
											fontWeight: FontWeight.w600,
											color: AppColors.primaryDark
										),
										textAlign: TextAlign.center
									)
								),

								SpacerHeights.h12,

								Padding(
									padding: const EdgeInsets.symmetric(horizontal: 24),
									child: Text(
										AppLocalizations.of(context)!.introMainSlide5Descriptio,
										style: TextStyles.bodyMEmphasis.copyWith(
											fontSize: 18,
											fontWeight: FontWeight.w700
										),
										textAlign: TextAlign.center
									)
								),

								SpacerHeights.h12,

								_buildItem(),

								Padding(
									padding: const EdgeInsets.only(
										left: 24,
										right: 24,
										top: 12
									),
									child: MainAppButton(
										label: AppLocalizations.of(context)!.introMainButtonSlide3,
										onPressed: onTap,
										textColor: AppColors.textButton,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.none,
										backgroundColor: AppColors.primary
									)
								)
							]
						)
					)
				)
			]
		);
	}

	Widget _buildItem() {
		return ListView.builder(
			shrinkWrap: true,
			physics: const NeverScrollableScrollPhysics(),
			itemCount: items.length,
			itemBuilder: (context, index) {
				return Padding(
					padding: const EdgeInsets.symmetric(horizontal: 24),
					child: _buildItemRow(items[index])
				);
			}
		);
	}

	Widget _buildItemRow(Map<String, dynamic> item) {
		return Padding(
			padding: const EdgeInsets.symmetric(vertical: 4),
			child: Row(
				children: [
					Image.asset('${appConfig.assetsPath}/asterisk.png'),

					SpacerWidths.w16,

					Expanded(
						child: Text(
							item['text'],
							style: TextStyles.bodyMRegular.copyWith(
								fontSize: 16,
								color: AppColors.black,
								fontWeight: FontWeight.w500
							)
						)
					)
				]
			)
		);
	}
}
