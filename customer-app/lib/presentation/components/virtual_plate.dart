import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';

import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/main/main_button.dart';

class VirtualPlate extends StatelessWidget {
	final String plate;
	final String? imageUrl, countryFlagUrl;
	final AppConfig appConfig;
	final bool virtualPlateText;

	const VirtualPlate({
		super.key,
		required this.plate,
		required this.appConfig,
		this.virtualPlateText = false,
		this.imageUrl,
		this.countryFlagUrl
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;
		final bool isAride = appConfig is ArideConfig;

		return virtualPlateText ? 
			_textVirtualPlate(
				context: context,
				l10n: l10n
			) : 
			_imageVirtualPlate(
				context: context,
				l10n: l10n,
				isAride: isAride
			);
	}

	Widget _imageVirtualPlate({
		required BuildContext context,
		required AppLocalizations l10n,
		required bool isAride
	}) {
		return Container(
			decoration: BoxDecoration(
				border: Border.all(
					color: Colors.black,
					width: 1.5,
				),
				borderRadius: BorderRadius.circular(10)
			),
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.stretch,
				children: [
					Container(
						padding: const EdgeInsets.symmetric(
							vertical: 4,
							horizontal: 8,
						),
						decoration: BoxDecoration(
							color: isAride ? 
								AppColors.primary : 
								AppColors.black,
							borderRadius: const BorderRadius.vertical(
								top: Radius.circular(6)
							)
						),
						child: Row(
							mainAxisAlignment: MainAxisAlignment.end,
							children: [
								_buildBrandImage(isAride),

								const Spacer(),

								if (!isAride)
								Text(
									l10n.virtualPlate,
									textAlign: TextAlign.center,
									style: TextStyles.bodyMRegular.copyWith(
										fontSize: 12,
										color: Colors.white,
										fontWeight: FontWeight.bold
									)
								),

								const Spacer(),

								Image.asset(
									countryFlagUrl ??
										'assets/aride_park/brflag.png'
								)
							]
						)
					),

					Row(
						children: [
							Expanded(
								child: Padding(
									padding: const EdgeInsets.only(left: 10.0),
									child: Center(
										child: Text(
											plate,
											style: TextStyles.bodyBold().copyWith(
												fontSize: 40,
												height: 1.4,
												color: AppColors.black,
												letterSpacing: 10,
												fontWeight: FontWeight.bold
											)
										)
									)
								)
							),

							_informationIcon(context, l10n)
						]
					)
				]
			)
		);
	}

	Widget _textVirtualPlate({
		required BuildContext context,
		required AppLocalizations l10n,
	}) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Row(
					crossAxisAlignment: CrossAxisAlignment.center,
					mainAxisAlignment: MainAxisAlignment.start,
					spacing: 10,
					children: [
						Center(
							child: Text(
								'${l10n.virtualPlate} - $plate',
								style: TextStyles.bodyMRegular.copyWith(
									fontSize: 10,
									color: AppColors.black,
									fontWeight: FontWeight.w400
								)
							)
						),

						_informationIcon(context, l10n)
					]
				)
			]
		);
	}

	Widget _informationIcon(
		BuildContext context,
		AppLocalizations l10n,
	) {
		return GestureDetector(
			onTap: () => _showDialog(context, l10n),
			child: Padding(
				padding: const EdgeInsets.only(right: 10.0),
				child: SvgPicture.asset(
					'assets/icons/question_mark.svg'
				)
			)
		);
	}

	Future<void> _showDialog(
		BuildContext context,
		AppLocalizations l10n,
	) {
		return showModalBottomSheet<bool>(
			context: context,
			backgroundColor: Colors.white,
			shape: const RoundedRectangleBorder(
				borderRadius: BorderRadius.vertical(
					top: Radius.circular(16)
				)
			),
			builder: (_) {
				return SafeArea(
					child: IntrinsicHeight(
						child: Padding(
							padding: const EdgeInsets.all(20),
							child: Column(
								children: [
									Container(
										height: 4,
										width: 40,
										margin: const EdgeInsets.only(
											bottom: 20
										),
										decoration: BoxDecoration(
											color: Colors.grey.shade400,
											borderRadius: BorderRadius.circular(2)
										)
									),

									Text(
										l10n.virtualPlate,
										textAlign: TextAlign.center,
										style: TextStyles.cardTitle(16)
									),

									SpacerHeights.h22,

									Text(
										l10n.virtualPlateInfo,
										textAlign: TextAlign.center,
										style: TextStyles.bodySmall().copyWith(
											height: 1.4,
											fontSize: 12,
											color: AppColors.black,
											fontWeight: FontWeight.w500
										)
									),

									SpacerHeights.h22,

									MainAppButton(
										label: l10n.contractButtonTextUnderstood,
										onPressed: () =>
											Navigator.of(context).pop(),
										textColor: appConfig.onPrimaryColor,
										borderRadius: appConfig.borderRadius,
										type: MainButtonType.large,
										backgroundColor: appConfig.primaryColor
									)
								]
							)
						)
					)
				);
			}
		);
	}

	Widget _buildBrandImage(bool isAride) {
		if (isAride) {
			return Image.asset(
				'assets/aride/aride_plate.png',
				height: 32,
				width: 80
			);
		}

		return Image.asset(
			'assets/aride_park/aride_park_logo.png',
			height: 30,
			width: 40
		);
	}
}
