import 'package:flutter/material.dart';

import 'package:aride/domain/entities/equipment/equipment_model.dart';
import 'package:aride/domain/entities/contract/contract_invoice.dart';
import 'package:aride/domain/entities/contract.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/entities/store.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';

import 'package:aride/presentation/pages/splash/splash_page.dart';
import 'package:aride/presentation/pages/home/home_page.dart';
import 'package:aride/presentation/pages/login/login_page.dart';
import 'package:aride/presentation/pages/register/user/register_user_page.dart';
import 'package:aride/presentation/pages/register/vehicle/register_vehicle_page.dart';
import 'package:aride/presentation/pages/update/vehicle/update_vehicle_page.dart';
import 'package:aride/presentation/pages/vehicles/my_vehicles_page.dart';
import 'package:aride/presentation/pages/password/recover/password_recover_page.dart';
import 'package:aride/presentation/pages/password/reset/password_reset_page.dart';
import 'package:aride/presentation/pages/onboarding/onboarding_page.dart';
import 'package:aride/presentation/pages/equipment_models/equipment_models_page.dart';
import 'package:aride/presentation/pages/equipment_models/detail/equipment_detail_page.dart';
import 'package:aride/presentation/pages/password/reset/password_reset_success_page.dart';
import 'package:aride/presentation/pages/notifications/notifications_page.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_nearby_stores_page.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_page.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_virtual_plate_no_client_page.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_virtual_plate_page.dart';
import 'package:aride/domain/entities/contract_product.dart';
import 'package:aride/presentation/pages/coverage/coverage_page.dart';
import 'package:aride/presentation/pages/coverage/coverage_product_detail_page.dart';
import 'package:aride/presentation/pages/credit_card/add_credit_card/credit_add_card_page.dart';
import 'package:aride/presentation/pages/credit_card/list_credit_card/credit_card_page.dart';
import 'package:aride/presentation/pages/payments/payments_page.dart';
import 'package:aride/presentation/pages/payments/payments_undestand_problem_page.dart';
import 'package:aride/presentation/pages/payments/payments_unprocessed_installment_page.dart';
import 'package:aride/presentation/pages/webview/bitrix_chat_webview_page.dart';
import 'package:aride/presentation/pages/eclub/eclub_webview_page.dart';
import 'package:aride/presentation/pages/schedule_service/details/schedule_service_details_page.dart';
import 'package:aride/presentation/pages/schedule_service/calendar/schedule_service_calendar_page.dart';
import 'package:aride/presentation/pages/schedule_service/appointments/schedule_service_appointments_page.dart';
import 'package:aride/presentation/pages/schedule_service/history/schedule_service_history_page.dart';
import 'package:aride/presentation/pages/schedule_service/orders/schedule_service_open_orders_page.dart';
import 'package:aride/presentation/pages/schedule_service/quotes/schedule_service_quote_details_page.dart';
import 'package:aride/presentation/pages/schedule_service/quotes/schedule_service_quotes_page.dart';
import 'package:aride/presentation/pages/schedule_service/history/schedule_service_order_details_page.dart';
import 'package:aride/presentation/pages/schedule_service/store/schedule_service_store_page.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_summary_page.dart';
import 'package:aride/presentation/pages/schedule_service/summary/schedule_service_success_page.dart';
import 'package:aride/domain/entities/service_type.dart';
import 'package:aride/presentation/models/schedule_service_summary_args.dart';
import 'package:aride/presentation/pages/terms/terms_of_user_page.dart';
import 'package:aride/presentation/pages/tracking/tracking_page.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_page.dart';

import 'package:aride/presentation/enums/home_fragment.dart';

import 'package:aride/presentation/fragments/my_contracts/vehicle/my_contract_vehicle_details.dart';

import 'package:aride/presentation/routes/app_routes.dart';

class AppRouter {
	static Route<dynamic> generateRoute(RouteSettings settings) {
		final String? name = settings.name;
		final Object? args = settings.arguments;

		final WidgetBuilder? simple = _resolveSimpleRoutes(name);
		if (simple != null) {
			return _buildRoute(
				settings,
				Builder(builder: simple)
			);
		}

		final Route<dynamic>? argRoute = _resolveArgumentRoutes(name, args, settings);
		if (argRoute != null) {
			return argRoute;
		}

		return _buildRoute(
			settings,
			Scaffold(
				body: Center(
					child: Text('Route not found: $name')
				)
			)
		);
	}

	static WidgetBuilder? _resolveSimpleRoutes(String? name) {
		final routes = <String, WidgetBuilder>{
			AppRoutes.splash: (_) => const SplashPage(),
			AppRoutes.login: (_) => const LoginPage(),
			AppRoutes.registerUser: (_) => const RegisterUserPage(),
			AppRoutes.userTerms: (_) => const TermsOfUserPage(),
			AppRoutes.registerVehicle: (_) => const RegisterVehiclePage(),
			AppRoutes.passwordRecover: (_) => const PasswordRecoverPage(),
			AppRoutes.passwordReset: (_) => const PasswordResetPage(),
			AppRoutes.passwordResetSuccess: (_) => const PasswordResetSuccessPage(),
			AppRoutes.onboarding: (_) => const OnboardingPage(),
			AppRoutes.notifications: (_) => const NotificationsPage(),
			AppRoutes.aridePark: (_) => const ArideParkPage(),
			AppRoutes.arideParkNearbyStores: (_) => const ArideParkNearbyStoresPage(),
			AppRoutes.arideParkVirtualPlate: (_) => const ArideParkVirtualPlatePage(),
			AppRoutes.arideParkVirtualPlateNoClient: (_) =>
				const ArideParkVirtualPlateNoClientPage(),
			AppRoutes.paymentsUnderstandProblem: (_) =>
				const PaymentsUndestandProblemPage(),
			AppRoutes.creditCardAdd: (_) => const CreditCardAddPage(),
			AppRoutes.chatbotWebView: (_) => const BitrixChatWebViewPage(),
			AppRoutes.eclubWebView: (_) => const EClubWebViewPage()
		};

		return routes[name];
	}

	static MaterialPageRoute<dynamic> _buildRoute(
		RouteSettings settings,
		Widget page
	) {
		return MaterialPageRoute(
			builder: (_) => page,
			settings: settings
		);
	}

	static MaterialPageRoute<T> _buildTypedRoute<T>(
		RouteSettings settings,
		Widget page
	) {
		return MaterialPageRoute<T>(
			builder: (_) => page,
			settings: settings
		);
	}

	static Route<dynamic>? _resolveArgumentRoutes(
		String? name,
		Object? args,
		RouteSettings settings
	) {
		if (name == AppRoutes.home) {
			final HomeFragment? fragment = args is HomeFragment ? args : null;

			return _buildRoute(
				settings,
				HomePage(fragment: fragment)
			);
		}

		if (name == AppRoutes.myVehicles) {
			final Map<String, dynamic> map = args as Map<String, dynamic>;

			return _buildTypedRoute<Vehicle>(
				settings,
				MyVehiclesPage(
					vehicles: map['vehicles'] as List<Vehicle>,
					selectedVehicle: map['selectedVehicle'] as Vehicle?,
				)
			);
		}

		if (name == AppRoutes.tracking) {
			return _buildRoute(settings, const TrackingPage());
		}

		if (name == AppRoutes.trackingHistory) {
			if (args is TrackingPositionItem) {
				return _buildRoute(settings, TrackingHistoryPage(vehicle: args));
			}

			return _error(settings);
		}

		if (name == AppRoutes.updateVehicle) {
			if (args is Vehicle) {
				return _buildRoute(settings, EditVehiclePage(vehicle: args));
			} else {
				return _error(settings);
			}
		}
		if (name == AppRoutes.equipmentDetail) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				EquipmentDetailPage(
					equipment: map['equipment'] as EquipmentModel,
					nearbyStoreCallback: map['nearbyStoreCallback'] as VoidCallback
				)
			);
		}

		if (name == AppRoutes.equipmentModels) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				EquipmentModelsPage(
					nearbyStoreCallback: map['nearbyStoreCallback'] as VoidCallback
				)
			);
		}

		if (name == AppRoutes.contractVehicleDetails) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				MyContractVehicleDetails(
					contract: map['contract'] as Contract,
					vehicle: map['vehicle'] as Vehicle
				)
			);
		}
		if (name == AppRoutes.payments) {
			final Map<String, dynamic> map =
				settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				PaymentsPage(
					contract: map['contract'] as Contract,
					vehicle: map['vehicle'] as Vehicle?
				)
			);
		}
		if (name == AppRoutes.paymentsUnprocessedInstallmentPage) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				PaymentsUnprocessedInstallmentPage(
					contract: map['contract'] as Contract,
					vehicle: map['vehicle'] as Vehicle,
					contractInvoice: map['contractInvoice'] as ContractInvoice
				)
			);
		}
		if (name == AppRoutes.creditCard) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				CreditCardPage(
					contractDefaultCardId: map['contractDefaultCardId'] as String?,
					contractHash: map['contractHash'] as String,
				)
			);
		}
		if (name == AppRoutes.scheduleServiceSuccess) {
			return _buildRoute(settings, const ScheduleServiceSuccessPage());
		}

		if (name == AppRoutes.scheduleServiceSummary) {
			final ScheduleServiceSummaryArgs summaryArgs = settings.arguments as ScheduleServiceSummaryArgs;

			return _buildRoute(
				settings,
				ScheduleServiceSummaryPage(
					serviceType: summaryArgs.serviceType,
					store: summaryArgs.store,
					date: summaryArgs.date,
					slot: summaryArgs.slot,
					vehicle: summaryArgs.vehicle,
					km: summaryArgs.km,
					observations: summaryArgs.observations,
					customerName: summaryArgs.customerName,
					phone: summaryArgs.phone,
					email: summaryArgs.email
				)
			);
		}

		if (name == AppRoutes.scheduleServiceCalendar) {
			final Map<String, dynamic> map = settings.arguments as Map<String, dynamic>;

			return _buildRoute(
				settings,
				ScheduleServiceCalendarPage(
					serviceType: map['serviceType'] as ServiceType?,
					vehicle: map['vehicle'] as Vehicle,
					km: map['km'] as String,
					observations: map['observations'] as String
				)
			);
		}

		if (name == AppRoutes.scheduleServiceHistory) {
			return _buildRoute(settings, const ScheduleServiceHistoryPage());
		}

		if (name == AppRoutes.scheduleServiceAppointments) {
			return _buildRoute(settings, const ScheduleServiceAppointmentsPage());
		}

		if (name == AppRoutes.scheduleServiceOpenOrders) {
			return _buildRoute(settings, const ScheduleServiceOpenOrdersPage());
		}

		if (name == AppRoutes.scheduleServiceQuotes) {
			return _buildRoute(settings, const ScheduleServiceQuotesPage());
		}

		if (name == AppRoutes.scheduleServiceQuoteDetails) {
			return _buildRoute(
				settings,
				ScheduleServiceQuoteDetailsPage(quoteId: args as String)
			);
		}

		if (name == AppRoutes.scheduleServiceOrderDetails) {
			return _buildRoute(
				settings,
				ScheduleServiceOrderDetailsPage(serviceOrderId: args as String)
			);
		}

		if (name == AppRoutes.scheduleServiceStore) {
			return _buildTypedRoute<Store>(settings, const ScheduleServiceStorePage());
		}

		if (name == AppRoutes.scheduleServiceDetails) {
			if (args is ServiceType) {
				return _buildRoute(
					settings,
					ScheduleServiceDetailsPage(serviceType: args)
				);
			} else {
				return _error(settings);
			}
		}

		if (name == AppRoutes.coverage) {
			final Map<String, dynamic>? map = args is Map<String, dynamic> ? args : null;
			final Vehicle? vehicle = map?['vehicle'] as Vehicle?;
			final Contract? contract = map?['contract'] as Contract?;

			if (contract != null) {
				return _buildRoute(
					settings,
					CoveragePage(
						vehicle: vehicle,
						contract: contract
					)
				);
			}

			return _error(settings);
		}

		if (name == AppRoutes.coverageProductDetail) {
			if (args is ContractProduct) {
				return _buildRoute(
					settings,
					CoverageProductDetailPage(product: args)
				);
			}

			return _error(settings);
		}

		return null;
	}

	static Route<dynamic> _error(RouteSettings settings) {
		return _buildRoute(
			settings,
			const Scaffold(
				body: Center(
					child: Text('Parameter not found')
				)
			)
		);
	}
}
