import 'package:aride/di/injection.dart';

import 'package:aride/app/service/analytics_service.dart';
import 'package:aride/data/network/providers/token_provider.dart';

import 'package:aride/domain/usecases/auth/biometric/clear_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';
import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';
import 'package:aride/domain/usecases/auth/register_user_usecase.dart';
import 'package:aride/domain/usecases/auth/send_reset_password_usecase.dart';
import 'package:aride/domain/usecases/contract/get_contract_invoices_list_usecase.dart';
import 'package:aride/domain/usecases/contract/get_my_contract_by_hashid_usecase.dart';
import 'package:aride/domain/usecases/contract/get_qrcode_pix_usecase.dart';
import 'package:aride/domain/usecases/contract/set_card_contract_usecase.dart';
import 'package:aride/domain/usecases/credit_card/add_credit_card_pagarme_usecase.dart';
import 'package:aride/domain/usecases/credit_card/delete_credit_card_usecase.dart';
import 'package:aride/domain/usecases/credit_card/get_credit_cards_list_usecase.dart';
import 'package:aride/domain/usecases/credit_card/save_credit_card_usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_models_usecase.dart';
import 'package:aride/domain/usecases/equipment/get_equipment_types_usecase.dart';
import 'package:aride/domain/usecases/get_aride_park_benefits_usecase.dart';
import 'package:aride/domain/usecases/get_benefits_list_usecase.dart';
import 'package:aride/domain/usecases/get_store_list_usecase.dart';
import 'package:aride/domain/usecases/get_support_list_usecase.dart';
import 'package:aride/domain/usecases/get_zipcode_usecase.dart';
import 'package:aride/domain/usecases/notification/add_notification_usecase.dart';
import 'package:aride/domain/usecases/notification/clear_all_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/load_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/read_notification_usecase.dart';
import 'package:aride/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:aride/domain/usecases/onboarding/get_onboarding_status_usecase.dart';
import 'package:aride/domain/usecases/rule/disable_anchor_usecase.dart';
import 'package:aride/domain/usecases/rule/enable_anchor_usecase.dart';
import 'package:aride/domain/usecases/term/accept_term_usecase.dart';
import 'package:aride/domain/usecases/term/check_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_general_term_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_history_position_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_address_positions_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_last_positions_usecase.dart';
import 'package:aride/domain/entities/tracking/tracking_position_item.dart';
import 'package:aride/domain/entities/vehicle.dart';
import 'package:aride/domain/usecases/vehicle/get_vehicles_list_usecase.dart';
import 'package:aride/domain/usecases/vehicle/update_vehicle_usecase.dart';

import 'package:aride/presentation/fragments/benefits/benefits_viewmodel.dart';
import 'package:aride/presentation/fragments/my_contracts/my_contracts_viewmodel.dart';
import 'package:aride/presentation/fragments/my_contracts/vehicle/my_contracts_vehicle_viewmodel.dart';
import 'package:aride/presentation/fragments/start/start_viewmodel.dart';
import 'package:aride/presentation/fragments/stores/stores_viewmodel.dart';
import 'package:aride/presentation/fragments/support/support_viewmodel.dart';
import 'package:aride/presentation/pages/aride_park/aride_park_viewmodel.dart';
import 'package:aride/presentation/pages/coverage/coverage_viewmodel.dart';
import 'package:aride/presentation/pages/credit_card/add_credit_card/credit_add_card_viewmodel.dart';
import 'package:aride/presentation/pages/credit_card/list_credit_card/credit_card_viewmodel.dart';
import 'package:aride/presentation/pages/equipment_models/detail/equipment_detail_viewmodel.dart';
import 'package:aride/presentation/pages/equipment_models/equipment_viewmodel.dart';
import 'package:aride/presentation/pages/home/home_viewmodel.dart';
import 'package:aride/presentation/pages/login/login_viewmodel.dart';
import 'package:aride/presentation/pages/notifications/notifications_viewmodel.dart';
import 'package:aride/presentation/pages/onboarding/onboarding_viewmodel.dart';
import 'package:aride/presentation/pages/password/recover/password_recover_viewmodel.dart';
import 'package:aride/presentation/pages/password/reset/password_reset_viewmodel.dart';
import 'package:aride/presentation/pages/payments/payments_viewmodel.dart';
import 'package:aride/presentation/pages/register/user/register_user_viewmodel.dart';
import 'package:aride/presentation/pages/register/vehicle/register_vehicle_viewmodel.dart';
import 'package:aride/presentation/pages/register/vehicle/terms/register_vehicle_term_details_viewmodel.dart';
import 'package:aride/presentation/pages/splash/splash_viewmodel.dart';
import 'package:aride/presentation/pages/terms/terms_of_use_viewmodel.dart';
import 'package:aride/presentation/pages/tracking/tracking_viewmodel.dart';
import 'package:aride/presentation/pages/tracking/history/tracking_history_viewmodel.dart';
import 'package:aride/presentation/pages/update/vehicle/update_vehicle_viewmodel.dart';

class InjectionViewModels {
	static void registerPageViewModels() {
		_registerAuthViewModels();
		_registerPaymentViewModels();
		_registerVehicleViewModels();
		_registerEquipmentViewModels();
		_registerContractViewModels();
		_registerOtherViewModels();
	}

	static void _registerAuthViewModels() {
		getIt
			..registerFactory(() => LoginViewModel())
			..registerFactory(
				() => RegisterUserViewModel(
					registerUserUseCase: getIt<RegisterUserUseCase>()
				)
			)
			..registerFactory(
				() => PasswordRecoverViewModel(
					sendResetPasswordUseCase: getIt<SendResetPasswordUseCase>(),
					clearBiometricCredentialsUseCase: getIt<ClearBiometricCredentialsUseCase>()
				)
			)
			..registerFactory(() => PasswordResetViewModel());
	}

	static void _registerPaymentViewModels() {
		getIt
			..registerFactory(
				() => PaymentsViewModel(
					getInvoicesUseCase: getIt<GetContractInvoicesListUsecase>(),
					generatePixUseCase: getIt<GeneratePixChargeUseCase>(),
					getContractUseCase: getIt<GetMyContractByHashIdUseCase>()
				)
			)
			..registerFactory(
				() => CreditAddCardViewModel(
					addOnPagarMeUseCase: getIt<AddCreditCardPagarMeUseCase>(),
					saveCreditCardUseCase: getIt<SaveCreditCardUseCase>(),
					getZipCodeUseCase: getIt<GetZipCodeUseCase>()
				)
			)
			..registerFactory(
				() => CreditCardViewModel(
					getCreditCardsListUseCase: getIt<GetCreditCardsListUseCase>(),
					deleteCreditCardUseCase: getIt<DeleteCreditCardUseCase>(),
					setContractCardUseCase: getIt<SetContractCardUseCase>()
				)
			);
	}

	static void _registerVehicleViewModels() {
		getIt
			..registerFactory(() => RegisterVehicleViewModel())
			..registerFactory(() => RegisterVehicleTermDetailsViewModel())
			..registerFactory(
				() => UpdateVehicleViewModel(
					getEquipmentTypesUseCase: getIt<GetEquipmentTypesUseCase>(),
					getEquipmentModelsUseCase: getIt<GetEquipmentModelsUseCase>(),
					updateVehicleDataUseCase: getIt<UpdateVehicleUseCase>()
				)
			);
	}

	static void _registerEquipmentViewModels() {
		getIt
			..registerFactory(
				() => EquipmentViewModel(
					getEquipmentModelsUseCase: getIt<GetEquipmentModelsUseCase>()
				)
			)
			..registerFactory(
				() => EquipmentDetailViewModel(
					getBenefitsListUseCase: getIt<GetBenefitsListUseCase>()
				)
			);
	}

	static void _registerContractViewModels() {
		getIt
			..registerFactory(
				() => MyContractsViewModel(
					getVehiclesListUseCase: getIt<GetVehiclesListUseCase>(),
					getBenefitsListUseCase: getIt<GetBenefitsListUseCase>()
				)
			)
			..registerFactoryParam<MyContractsVehicleViewModel, Vehicle, void>(
				(vehicle, _) => MyContractsVehicleViewModel(vehicle: vehicle)
			);
	}

	static void _registerOtherViewModels() {
		getIt
			..registerFactory(
				() => SplashViewModel(
					getSessionUseCase: getIt<GetSessionUseCase>(),
					generateClientCredentialUseCase: getIt<GenerateClientCredentialUseCase>(),
					getOnboardingStatusUseCase: getIt<GetOnboardingStatusUseCase>(),
					getGeneralTermUseCase: getIt<GetGeneralTermUseCase>(),
					checkTermStatusUseCase: getIt<CheckTermUseCase>(),
					tokenProvider: getIt<TokenProvider>()
				)
			)
			..registerFactory(
				() => OnboardingViewModel(
					completeOnboardingUseCase: getIt<CompleteOnboardingUseCase>()
				)
			)
			..registerFactory(() => HomeViewModel())
			..registerFactoryParam<StartViewModel, bool, void>(
				(isAride, _) => StartViewModel(isAride: isAride)
			)
			..registerFactory(
				() => ArideParkViewModel(
					getArideParkBenefitsListUseCase: getIt<GetArideParkBenefitsUseCase>(),
					getBenefitsListUseCase: getIt<GetBenefitsListUseCase>()
				)
			)
			..registerFactory(
				() => StoresViewModel(getStoreListUsecase: getIt<GetStoreListUseCase>())
			)
			..registerFactory(
				() => BenefitsViewModel(
					getBenefitsListUseCase: getIt<GetBenefitsListUseCase>()
				)
			)
			..registerFactory(
				() => TermsOfUseViewModel(
					getGeneralTermUseCase: getIt<GetGeneralTermUseCase>(),
					acceptTermUseCase: getIt<AcceptTermUseCase>(),
					logoutUserUseCase: getIt<LogoutUserUseCase>()
				)
			)
			..registerFactory(
				() => SupportViewModel(
					getSupportListUseCase: getIt<GetSupportListUseCase>()
				)
			)
			..registerLazySingleton(
				() => NotificationsViewModel(
					loadNotificationsUseCase: getIt<LoadNotificationsUseCase>(),
					addNotificationUseCase: getIt<AddNotificationUseCase>(),
					readNotificationUseCase: getIt<ReadNotificationUseCase>(),
					clearAllNotificationsUseCase: getIt<ClearAllNotificationsUseCase>()
				)
			)
			..registerFactory(() => CoverageViewModel())
			..registerFactory(
				() => TrackingViewModel(
					analyticsService: getIt<AnalyticsService>(),
					getLastPositionsUseCase: getIt<GetLastPositionsUseCase>(),
					enableAnchorUseCase: getIt<EnableAnchorUseCase>(),
					disableAnchorUseCase: getIt<DisableAnchorUseCase>()
				)
			)
			..registerFactoryParam<TrackingHistoryViewModel, TrackingPositionItem, void>(
				(vehicle, _) => TrackingHistoryViewModel(
					vehicle: vehicle,
					getAddressPositionsUseCase: getIt<GetAddressPositionsUseCase>(),
					getHistoryPositionUseCase: getIt<GetHistoryPositionUseCase>()
				)
			);
	}
}
