import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/l10n/app_localizations.dart';
import 'package:aride/presentation/components/cards/store_banner.dart';
import 'package:aride/presentation/components/dialogs/navigation_dialog.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/enums/store_type.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/theme/marketplace_styles.dart';
import 'package:aride/utils/launch_utils.dart';

class ScheduleServiceStoreCard extends StatelessWidget {
	final Store store;
	final AppConfig appConfig;
	final bool isSelected;
	final VoidCallback onSelect;

	const ScheduleServiceStoreCard({
		super.key,
		required this.store,
		required this.appConfig,
		required this.isSelected,
		required this.onSelect
	});

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return GestureDetector(
			onTap: onSelect,
			child: Container(
				margin: const EdgeInsets.symmetric(
					horizontal: 16,
					vertical: 8
				),
				decoration: BoxDecoration(
					color: isSelected ? 
						AppColors.yellowTint : 
						AppColors.white,
					borderRadius: BorderRadius.circular(MarketplaceStyles.cardRadius),
					border: Border.all(
						color: isSelected ? 
							AppColors.yellow100 : 
							AppColors.transparent,
						width: 2
					),
					boxShadow: isSelected ? 
						null : 
						MarketplaceStyles.cardShadow
				),
				clipBehavior: Clip.antiAlias,
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						StoreBanner(
							name: store.tradeName,
							height: 72,
							topLeft: !store.isUnknown ? 
								_typeBadge() : 
								null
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

									_metaRow(Icons.location_on_outlined, store.address),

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
											_actionIcon(
												icon: const Icon(
													Icons.route_outlined,
													size: 18,
													color: AppColors.black
												),
												onTap: () => _showRouteDialog(
													context,
													store.address
												)
											),

											SpacerWidths.w8,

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
											]
										]
									),

									SpacerHeights.h16,

									MainAppButton(
										label: isSelected ?
											l10n.scheduleServiceStoreCardSelected :
											l10n.scheduleServiceStoreCardSelect,
										onPressed: onSelect,
										backgroundColor: isSelected ? 
											AppColors.black : 
											AppColors.yellow100,
										textColor: isSelected ? 
											AppColors.yellow100 : 
											AppColors.black,
										borderRadius: 24,
										type: MainButtonType.large
									)
								]
							)
						)
					]
				)
			)
		);
	}

	Widget _typeBadge() {
		return Container(
			padding: const EdgeInsets.symmetric(
				horizontal: 10,
				vertical: 5
			),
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
				decoration: BoxDecoration(
					color: isSelected ? 
						AppColors.white : 
						AppColors.lightGrayFill,
					shape: BoxShape.circle
				),
				child: Center(child: icon)
			)
		);
	}

	Future<void> _showRouteDialog(BuildContext context, String address) async {
		await showDialog(
			context: context,
			builder: (_) => NavigationDialog(address: address)
		);
	}
}
