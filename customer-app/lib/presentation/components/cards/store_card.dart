import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/utils/launch_utils.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/entities/store.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/enums/store_type.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/presentation/components/cards/store_banner.dart';
import 'package:aride/presentation/components/main/main_button.dart'
	show MainAppButton, MainButtonType;
import 'package:aride/presentation/components/dialogs/navigation_dialog.dart';

class StoreCard extends StatelessWidget {
	final Store store;
	final AppConfig appConfig;

	const StoreCard({
		super.key,
		required this.store,
		required this.appConfig
	});

	String _getWhatsAppMessage(BuildContext context) => Uri.encodeComponent(
		AppLocalizations.of(context)!.storeWhatsAppMessage(appConfig.appName)
	);

	@override
	Widget build(BuildContext context) {
		return Container(
			margin: const EdgeInsets.symmetric(
				horizontal: 16,
				vertical: 8
			),
			decoration: BoxDecoration(
				color: AppColors.white,
				borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
				boxShadow: MarketplaceStyles.cardShadow
			),
			clipBehavior: Clip.antiAlias,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				children: [
					StoreBanner(
						name: store.tradeName,
						topLeft: !store.isUnknown
							? _typeBadge()
							: null
					),

					Padding(
						padding: const EdgeInsets.all(16),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.start,
							children: [
								Text(
									store.tradeName,
									style: TextStyles.cardHeading()
								),

								SpacerHeights.h8,

								_metaRow(
									Icons.location_on_outlined,
									store.address
								),

								if (store.landmark.isNotEmpty) ...[
									SpacerHeights.h4,

									_metaRow(
										Icons.near_me_outlined,
										store.landmark
									)
								],

								SpacerHeights.h16,

								Row(
									children: [
										Expanded(
											child: MainAppButton(
												label: AppLocalizations.of(context)!.storeCardTraceRoute,
												onPressed: () => _showTraceRouteDialog(context, store.address),
												textColor: AppColors.black,
												backgroundColor: AppColors.yellow100,
												borderRadius: 24,
												type: MainButtonType.small,
												fontSize: 12,
												width: null
											)
										),

										SpacerWidths.w12,

										_actionIcon(
											icon: const Icon(
												Icons.map_outlined,
												size: 18,
												color: AppColors.black
											),
											onTap: () => LaunchUtils.openMap(store.address)
										),

										if (store.socialMedia.instagram.isNotEmpty) ...[
											SpacerWidths.w8,

											_actionIcon(
												icon: const FaIcon(
													FontAwesomeIcons.instagram,
													size: 18,
													color: AppColors.black
												),
												onTap: () => LaunchUtils.openInstagram(
													store.socialMedia.instagram
												)
											)
										],

										if (store.phone.isNotEmpty) ...[
											SpacerWidths.w8,

											_actionIcon(
												icon: const Icon(
													Icons.phone_outlined,
													size: 18,
													color: AppColors.black
												),
												onTap: () => LaunchUtils.callPhone(store.phone)
											)
										],

										if (store.whatsApp.isNotEmpty) ...[
											SpacerWidths.w8,

											_actionIcon(
												icon: const FaIcon(
													FontAwesomeIcons.whatsapp,
													size: 18,
													color: AppColors.black
												),
												onTap: () => LaunchUtils.openWhatsApp(
													store.whatsApp,
													_getWhatsAppMessage(context)
												)
											)
										]
									]
								)
							]
						)
					)
				]
			)
		);
	}

	Widget _typeBadge() {
		return Container(
			padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
			decoration: BoxDecoration(
				color: AppColors.yellowTint,
				borderRadius: BorderRadius.circular(24)
			),
			child: Text(
				store.type.value.toUpperCase(),
				style: TextStyles.badge()
			)
		);
	}

	Widget _metaRow(IconData icon, String text) {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Icon(
					icon,
					size: 15,
					color: AppColors.textSecondary
				),

				SpacerWidths.w8,

				Expanded(
					child: Text(
						text,
						maxLines: 2,
						overflow: TextOverflow.ellipsis,
						style: TextStyles.meta()
					)
				)
			]
		);
	}

	Widget _actionIcon({
		required Widget icon,
		required VoidCallback onTap
	}) {
		return InkWell(
			onTap: onTap,
			customBorder: const CircleBorder(),
			child: Container(
				width: 38,
				height: 38,
				decoration: const BoxDecoration(
					color: AppColors.lightGrayFill,
					shape: BoxShape.circle
				),
				child: Center(child: icon)
			)
		);
	}

	Future<void> _showTraceRouteDialog(BuildContext context, String address) async {
		await showDialog(
			context: context,
			builder: (BuildContext context) {
				return NavigationDialog(
					address: address
				);
			}
		);
	}
}
