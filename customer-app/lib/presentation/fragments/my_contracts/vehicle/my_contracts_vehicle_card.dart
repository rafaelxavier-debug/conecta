import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/components/safe_network_image.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/spacer_widths_extension.dart';
import 'package:aride/presentation/theme/app_colors.dart';

import 'package:aride/l10n/app_localizations.dart';

class MyContractsVehicleCard extends StatefulWidget {
	final String vehicleName,
		vehicle,
		vehicleType,
		plate,
		imageUrl,
		color,
		nextService,
		chassis,
		warranty;
	final AppConfig appConfig;
	final VoidCallback? onTap;

	const MyContractsVehicleCard({
		super.key,
		required this.vehicleName,
		required this.vehicle,
		required this.vehicleType,
		required this.plate,
		required this.imageUrl,
		required this.color,
		required this.nextService,
		required this.warranty,
		required this.chassis,
		required this.appConfig,
		this.onTap,
	});

	@override
	State<MyContractsVehicleCard> createState() => _MyContractsVehicleCardState();
}

class _MyContractsVehicleCardState extends State<MyContractsVehicleCard> {
	final ValueNotifier<bool> _isExpanded = ValueNotifier(false);

	static const double _arrowSize = 28;

	@override
	void dispose() {
		_isExpanded.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		return ValueListenableBuilder<bool>(
			valueListenable: _isExpanded,
			builder: (context, expanded, _) {
				return GestureDetector(
					onTap: widget.onTap,
					child: Card(
						color: Colors.white,
						shape: RoundedRectangleBorder(
							borderRadius: BorderRadius.circular(16),
							side: BorderSide(
								color: expanded ? 
									widget.appConfig.primaryColor :
									Colors.transparent,
								width: 2
							)
						),
						elevation: 3,
						child: AnimatedContainer(
							duration: const Duration(
								milliseconds: 200
							),
							width: double.infinity,
							padding: const EdgeInsets.all(16),
							child: Stack(
								children: [
									Padding(
										padding: EdgeInsets.only(bottom: _arrowSize + 8),
										child: Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: [
												Row(
													children: [
														Expanded(
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	Text(
																		widget.vehicleName,
																		style: TextStyles.cardTitle(16)
																	),

																	SpacerHeights.h8,

																	Text(
																		widget.vehicleType,
																		style: TextStyles.bodyMRegular.copyWith(
																			fontWeight: FontWeight.w400,
																			fontSize: 16,
																			color: AppColors.black
																		)
																	),

																	Text(
																		widget.vehicle,
																		style: TextStyles.bodyMRegular.copyWith(
																			fontWeight: FontWeight.w400,
																			fontSize: 16,
																			color: AppColors.black
																		)
																	),

																	SpacerHeights.h10,

																	if(widget.plate.isNotEmpty)
																		Text(
																			'${l10n.virtualPlate}: ${widget.plate}',
																			style: TextStyles.bodyMRegular.copyWith(
																				fontWeight: FontWeight.w300,
																				fontSize: 11,
																				color: AppColors.black
																			)
																		)
																]
															)
														),

														SpacerWidths.w8,

														SafeNetworkImage(
															imageUrl: widget.imageUrl
														)
													]
												),

												AnimatedCrossFade(
													firstChild: const SizedBox.shrink(),
													secondChild: _buildExpandedInfo(l10n),
													crossFadeState: expanded ? 
														CrossFadeState.showSecond : 
														CrossFadeState.showFirst,
													duration: const Duration(
														milliseconds: 200
													)
												)
											]
										)
									),

									Positioned(
										right: 0,
										bottom: 0,
										child: GestureDetector(
											onTap: () => _isExpanded.value = !expanded,
											child: Icon(
												expanded ? 
													Icons.arrow_drop_up : 
													Icons.arrow_drop_down,
												size: _arrowSize,
												color: AppColors.black
											)
										)
									)
								]
							)
						)
					)
				);
			}
		);
	}

	Widget _buildExpandedInfo(AppLocalizations l10n) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				SpacerHeights.h16,

				Text(
					'${l10n.chassis}: ${widget.chassis}',
					style: TextStyles.bodyMRegular.copyWith(
						fontWeight: FontWeight.w500,
						fontSize: 12,
						color: AppColors.black
					)
				),

				Text(
					'${l10n.color} - ${widget.color}',
					style: TextStyles.bodyMRegular.copyWith(
						fontWeight: FontWeight.w500,
						fontSize: 12,
						color: AppColors.black
					)
				),

				Text(
					'${l10n.virtualPlate} - ${widget.plate}',
					style: TextStyles.bodyMRegular.copyWith(
						fontWeight: FontWeight.w500,
						fontSize: 12,
						color: AppColors.black
					)
				),

				Text(
					'${l10n.warranty} - ${widget.warranty}',
					style: TextStyles.bodyMRegular.copyWith(
						fontWeight: FontWeight.w500,
						fontSize: 12,
						color: AppColors.black
					)
				),

				Text(
					'${l10n.nextService} - ${widget.nextService}',
					style: TextStyles.bodyMRegular.copyWith(
						fontWeight: FontWeight.w500,
						fontSize: 12,
						color: AppColors.black
					)
				)
			]
		);
	}
}
