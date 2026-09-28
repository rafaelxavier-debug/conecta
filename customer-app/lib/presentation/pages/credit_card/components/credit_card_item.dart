import 'package:aride/app/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:aride/domain/entities/credit_card/credit_card_info.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/app/theme/text_styles.dart';

class CreditCardItem extends StatelessWidget {
	static const int menuBecomePrincipal = 1,
		menuDelete = 2;

	final CreditCardInfo cardInfo;
	final Widget brandIcon;
	final bool isSelected;
	final VoidCallback? onTap, onSet, onRemove;
	final AppConfig appConfig;

	const CreditCardItem({
		super.key,
		required this.cardInfo,
		required this.brandIcon,
		this.isSelected = false,
		this.onTap,
		this.onSet,
		this.onRemove,
		required this.appConfig
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return GestureDetector(
			onTap: onTap,
			child: Card(
				elevation: isSelected ? 3 : 1,
				color: isSelected ? 
					appConfig.primaryColorLight:
					Colors.white,
				shape: RoundedRectangleBorder(
					borderRadius: BorderRadius.circular(16),
					side: isSelected ? 
						BorderSide(
							color: appConfig.primaryColor,
							width: 1
						) : 
						BorderSide.none
				),
				child: Padding(
					padding: const EdgeInsets.all(16),
					child: Row(
						crossAxisAlignment: CrossAxisAlignment.center,
						children: [
							brandIcon,

							SpacerWidths.w12,

							Expanded(
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										Text(
											cardInfo.maskedNumber,
											style: TextStyles.bodyMRegular.copyWith(
												fontWeight: FontWeight.w700,
												color: AppColors.black,
												fontSize: 16
											)
										),

										SpacerHeights.h4,

										Text(
											'expira em ${cardInfo.expiration}',
											style: TextStyles.bodySmall().copyWith(
												color: AppColors.black,
												fontWeight: FontWeight.w400,
												fontSize: 14
											)
										)
									]
								)
							),

							if (!isSelected)
							PopupMenuButton<int>(
								color: AppColors.black,
								padding: EdgeInsets.zero,
								offset: const Offset(0, 20),
								onSelected: (index) {
									if (index == menuBecomePrincipal) onSet?.call();
									if (index == menuDelete) onRemove?.call();
								},
								itemBuilder: (context) => [
									PopupMenuItem(
										value: menuBecomePrincipal,
										child: Container(
											color: AppColors.black,
											child: Row(
												spacing: 10,
												crossAxisAlignment:
													CrossAxisAlignment.center,
												mainAxisAlignment:
													MainAxisAlignment.start,
												children: [
													Padding(
														padding: const EdgeInsets.all(9.0),
														child: SvgPicture.asset(
															'assets/icons/star.svg'
														)
													),

													Expanded(
														child: Text(
															l10n.creditCardLabelMakePrimary,
															style: TextStyles.bodyMRegular.copyWith(
																fontWeight: FontWeight.w400,
																color: AppColors.white,
																fontSize: 14
															)
														)
													)
												]
											)
										)
									),

									PopupMenuItem(
										value: menuDelete,
										child: Row(
											spacing: 10,
											crossAxisAlignment:
												CrossAxisAlignment.center,
											mainAxisAlignment:
												MainAxisAlignment.start,
											children: [
												SvgPicture.asset(
													'assets/icons/delete.svg'
												),

												Expanded(
													child: Text(
														l10n.creditCardLabelDelete,
														style: TextStyles.bodyMRegular.copyWith(
															fontWeight: FontWeight.w400,
															color: AppColors.white,
															fontSize: 14
														)
													)
												)
											]
										)
									)
								]
							)
						]
					)
				)
			)
		);
	}
}
