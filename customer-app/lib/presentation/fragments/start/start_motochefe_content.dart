import 'package:flutter/material.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/constants/marketing_constants.dart';
import 'package:aride/domain/entities/vehicle.dart';

import 'package:aride/presentation/models/start_data.dart';
import 'package:aride/presentation/components/vehicle/vehicle_header.dart';
import 'package:aride/presentation/components/sections/banners_section.dart';
import 'package:aride/presentation/components/sections/benefits_section.dart';
import 'package:aride/presentation/components/sections/vehicle_models_section.dart';
import 'package:aride/presentation/components/sections/services_section.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

import 'package:aride/utils/noop.dart';

class StartMotochefeContent extends StatelessWidget {
	final AppConfig appConfig;
	final StartData data;
	final bool hasSession;
	final VoidCallback nearbyStoreCallback;
	final void Function(String vehicleId) onDeleteVehicle;
	final VoidCallback? onContracts, onTracking, onSchedule, onEclub;

	const StartMotochefeContent({
		super.key,
		required this.appConfig,
		required this.data,
		required this.hasSession,
		required this.nearbyStoreCallback,
		required this.onDeleteVehicle,
		this.onContracts,
		this.onTracking,
		this.onSchedule,
		this.onEclub
	});

	@override
	Widget build(BuildContext context) {
		return SingleChildScrollView(
			child: Column(
				children: [
					VehicleHeader(
						vehicles: data.vehicles,
						hasSession: hasSession,
						onDelete: (Vehicle vehicle) => onDeleteVehicle(vehicle.vehicleId)
					),

					SpacerHeights.h27,

					const BannersSection(
						placement: MarketingConstants.homeBannerPlacement
					),

					if (hasSession) ...[
						ServicesSection(
							appConfig: appConfig,
							onContracts: onContracts ?? doNothing,
							onTracking: onTracking ?? doNothing,
							onSchedule: onSchedule ?? doNothing,
							onEclub: onEclub ?? doNothing
						),

						SpacerHeights.h24
					],

					VehicleModelsSection(
						equipmentList: data.equipmentModels,
						nearbyStoreCallback: nearbyStoreCallback
					),

					SpacerHeights.h24,

					BenefitsSection(
						benefitsList: data.benefits,
						appConfig: appConfig
					)
				]
			)
		);
	}
}
