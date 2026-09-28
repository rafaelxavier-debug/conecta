import 'package:flutter/material.dart';

import 'package:aride/presentation/routes/app_routes.dart';

import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/presentation/models/schedule_service_summary_args.dart';

extension NavigationExtension on BuildContext {
	Future<T?> pushCoverage<T>({required Contract contract, Vehicle? vehicle}) {
		return _push(
			AppRoutes.coverage,
			arguments: {'vehicle': vehicle, 'contract': contract},
		);
	}
	Future<T?> pushCoverageProductDetail<T>({required ContractProduct product}) {
		return _push(
			AppRoutes.coverageProductDetail,
			arguments: product
		);
	}

	Future<T?> pushLogin<T>() => _push(AppRoutes.login);
	Future<T?> pushRegister<T>() => _push(AppRoutes.registerUser);
	Future<T?> pushPasswordRecover<T>() => _push(AppRoutes.passwordRecover);
	Future<T?> pushPasswordReset<T>() => _push(AppRoutes.passwordReset);
	Future<T?> pushResetSuccess<T>() => _push(AppRoutes.passwordResetSuccess);
	Future<T?> pushNotifications<T>() => _push(AppRoutes.notifications);
	Future<T?> pushRegisterVehicle<T>() => _push(AppRoutes.registerVehicle);
	Future<T?> pushAridePark<T>() => _push(AppRoutes.aridePark);
	Future<T?> pushArideParkNearbyStores<T>() =>
		_push(AppRoutes.arideParkNearbyStores);
	Future<T?> pushArideParkVirtualPlate<T>() =>
		_push(AppRoutes.arideParkVirtualPlate);
	Future<T?> pushArideParkVirtualPlateNoClient<T>() =>
		_push(AppRoutes.arideParkVirtualPlateNoClient);
	Future<T?> pushPaymentsUnderstandProblem<T>() =>
		_push(AppRoutes.paymentsUnderstandProblem);
	Future<T?> pushCreditCardAdd<T>() => _push(AppRoutes.creditCardAdd);
	Future<T?> pushReplacementLogin<T>() =>
		_pushReplacementNamed(AppRoutes.login);
	Future<T?> pushChatbotWebView<T>() => _push(AppRoutes.chatbotWebView);
	Future<T?> pushEClubWebView<T>() => _push(AppRoutes.eclubWebView);
	Future<T?> pushTracking<T>() => _push(AppRoutes.tracking);
	Future<T?> pushTrackingHistory<T>(TrackingPositionItem vehicle) =>
		_push(AppRoutes.trackingHistory, arguments: vehicle);

	Future<T?> pushEquipmentDetail<T>({
		required EquipmentModel equipment,
		required VoidCallback nearbyStoreCallback,
	}) => _push(
		AppRoutes.equipmentDetail,
		arguments: {
			'equipment': equipment,
			'nearbyStoreCallback': nearbyStoreCallback
		}
	);

	Future<T?> pushScheduleServiceDetails<T>({
		required ServiceType serviceType,
	}) => _push(AppRoutes.scheduleServiceDetails, arguments: serviceType);

	Future<T?> pushScheduleServiceCalendar<T>({
		required ServiceType serviceType,
		required Vehicle vehicle,
		required String km,
		required String observations,
	}) => _push(
		AppRoutes.scheduleServiceCalendar,
		arguments: {
			'serviceType': serviceType,
			'vehicle': vehicle,
			'km': km,
			'observations': observations
		}
	);

	Future<T?> pushScheduleServiceStore<T>() =>
		_push(AppRoutes.scheduleServiceStore);

	Future<T?> pushScheduleServiceHistory<T>() =>
		_push(AppRoutes.scheduleServiceHistory);

	Future<T?> pushScheduleServiceAppointments<T>() =>
		_push(AppRoutes.scheduleServiceAppointments);

	Future<T?> pushScheduleServiceOpenOrders<T>() =>
		_push(AppRoutes.scheduleServiceOpenOrders);

	Future<T?> pushScheduleServiceQuotes<T>() =>
		_push(AppRoutes.scheduleServiceQuotes);

	Future<T?> pushScheduleServiceQuoteDetails<T>({ required String quoteId }) =>
		_push(AppRoutes.scheduleServiceQuoteDetails, arguments: quoteId);

	Future<T?> pushScheduleServiceOrderDetails<T>({
		required String serviceOrderId
	}) => _push(AppRoutes.scheduleServiceOrderDetails, arguments: serviceOrderId);

	Future<T?> pushScheduleServiceSummary<T>(ScheduleServiceSummaryArgs args) =>
		_push(AppRoutes.scheduleServiceSummary, arguments: args);

	Future<Vehicle?> pushMyVehicles({
		required List<Vehicle> vehicles,
		Vehicle? selectedVehicle,
	}) => _push<Vehicle>(
		AppRoutes.myVehicles,
		arguments: {'vehicles': vehicles, 'selectedVehicle': selectedVehicle}
	);

	Future<T?> pushEditVehicle<T>(Vehicle vehicle) =>
		_push(AppRoutes.updateVehicle, arguments: vehicle);

	Future<T?> pushEquipmentModels<T>({
		required VoidCallback nearbyStoreCallback,
	}) => _push(
		AppRoutes.equipmentModels,
		arguments: {'nearbyStoreCallback': nearbyStoreCallback}
	);

	Future<T?> pushContractVehicleDetails<T>({
		required Contract contract,
		required Vehicle vehicle,
	}) => _push(
		AppRoutes.contractVehicleDetails,
		arguments: {'contract': contract, 'vehicle': vehicle}
	);
	Future<T?> pushPayments<T>({required Contract contract, Vehicle? vehicle}) => _push(
		AppRoutes.payments,
		arguments: {'contract': contract, 'vehicle': vehicle}
	);

	Future<T?> pushCreditCard<T>({
		required String contractDefaultCardId,
		required String contractHash,
	}) => _push(
		AppRoutes.creditCard,
		arguments: {
			'contractDefaultCardId': contractDefaultCardId,
			'contractHash': contractHash,
		},
	);

	Future<T?> pushPaymentsUnprocessedInstallmentPage<T>({
		required Contract contract,
		required Vehicle vehicle,
		required ContractInvoice contractInvoice,
	}) => _push(
		AppRoutes.paymentsUnprocessedInstallmentPage,
		arguments: {
			'contract': contract,
			'vehicle': vehicle,
			'contractInvoice': contractInvoice
		}
	);

	Future<T?> _push<T>(String routeName, {Object? arguments}) {
		return Navigator.pushNamed<T>(this, routeName, arguments: arguments);
	}

	Future<T?> _pushReplacementNamed<T>(String routeName, {Object? arguments}) {
		return Navigator.pushReplacementNamed<T, T>(
			this,
			routeName,
			arguments: arguments
		);
	}

	Future<T?> pushAndRemoveUntilSplash<T, TO extends Object?>() =>
		_pushAndRemoveUntil(AppRoutes.splash);
	Future<T?> pushAndRemoveUntilLogin<T, TO extends Object?>() =>
		_pushAndRemoveUntil(AppRoutes.login);
	Future<T?> pushAndRemoveUntilHome<T, TO extends Object?>({
		Object? arguments,
	}) => _pushAndRemoveUntil(AppRoutes.home, arguments: arguments);
	Future<T?> pushAndRemoveUntilOnboarding<T, TO extends Object?>() =>
		_pushAndRemoveUntil(AppRoutes.onboarding);
	Future<T?> pushAndRemoveUntilTerms<T, TO extends Object?>() =>
		_pushAndRemoveUntil(AppRoutes.userTerms);

	Future<T?> _pushAndRemoveUntil<T>(String routeName, {Object? arguments}) {
		return Navigator.pushNamedAndRemoveUntil<T>(
			this,
			routeName,
			(route) => false,
			arguments: arguments
		);
	}

	void pop<T extends Object?>([T? result]) {
		Navigator.pop(this, result);
	}
}
