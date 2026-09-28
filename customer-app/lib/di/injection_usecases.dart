import 'package:aride/di/injection.dart';

import 'package:aride/domain/repositories/aride_park_repository.dart';
import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/repositories/clubs_repository.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:aride/domain/repositories/equipment_models_repository.dart';
import 'package:aride/domain/repositories/invoices_repository.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/repositories/notification_consent_repository.dart';
import 'package:aride/domain/repositories/onboarding_repository.dart';
import 'package:aride/domain/repositories/payment_repository.dart';
import 'package:aride/domain/repositories/store_repository.dart';
import 'package:aride/domain/repositories/oficina_store_repository.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';
import 'package:aride/domain/repositories/support_repository.dart';
import 'package:aride/domain/repositories/terms_repository.dart';
import 'package:aride/domain/repositories/user_repository.dart';
import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/repositories/zipcode_repository.dart';
import 'package:aride/domain/repositories/service_type_repository.dart';
import 'package:aride/domain/repositories/banner_repository.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/repositories/rule_repository.dart';

import 'package:aride/domain/usecases/appointment/cancel_appointment_usecase.dart';
import 'package:aride/domain/usecases/appointment/get_appointments_usecase.dart';
import 'package:aride/domain/usecases/appointment/respond_reschedule_usecase.dart';
import 'package:aride/domain/usecases/history/get_next_revision_usecase.dart';
import 'package:aride/domain/usecases/history/get_open_service_orders_usecase.dart';
import 'package:aride/domain/usecases/history/get_service_history_usecase.dart';
import 'package:aride/domain/usecases/history/get_service_order_details_usecase.dart';
import 'package:aride/domain/usecases/quote/decide_quote_usecase.dart';
import 'package:aride/domain/usecases/quote/get_quote_details_usecase.dart';
import 'package:aride/domain/usecases/quote/get_quotes_usecase.dart';
import 'package:aride/domain/usecases/appointment/get_available_slots_usecase.dart';
import 'package:aride/domain/usecases/appointment/submit_schedule_service_usecase.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';

import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/authenticate_with_biometrics_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/can_authenticate_with_biometrics_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/clear_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/get_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/has_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/login_user_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';
import 'package:aride/domain/usecases/auth/refresh_token_usecase.dart';
import 'package:aride/domain/usecases/auth/register_user_usecase.dart';
import 'package:aride/domain/usecases/auth/biometric/save_biometric_credentials_usecase.dart';
import 'package:aride/domain/usecases/auth/save_device_token_usecase.dart';
import 'package:aride/domain/usecases/auth/send_reset_password_usecase.dart';
import 'package:aride/domain/usecases/auth/get_login_email_usecase.dart';
import 'package:aride/domain/usecases/contract/get_contract_invoices_list_usecase.dart';
import 'package:aride/domain/usecases/contract/get_contract_products_usecase.dart';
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
import 'package:aride/domain/usecases/get_my_contracts_list_usecase.dart';
import 'package:aride/domain/usecases/get_my_contracts_list_by_vehicle_usecase.dart';
import 'package:aride/domain/usecases/get_store_list_usecase.dart';
import 'package:aride/domain/usecases/get_oficina_store_list_usecase.dart';
import 'package:aride/domain/usecases/get_support_list_usecase.dart';
import 'package:aride/domain/usecases/get_zipcode_usecase.dart';
import 'package:aride/domain/usecases/notification/add_notification_usecase.dart';
import 'package:aride/domain/usecases/notification/clear_all_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/load_notifications_usecase.dart';
import 'package:aride/domain/usecases/notification/read_notification_usecase.dart';
import 'package:aride/domain/usecases/notification/save_notification_usecase.dart';
import 'package:aride/domain/usecases/notification_consent/should_show_notification_consent_usecase.dart';
import 'package:aride/domain/usecases/notification_consent/mark_notification_consent_as_shown_usecase.dart';
import 'package:aride/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:aride/domain/usecases/onboarding/get_onboarding_status_usecase.dart';
import 'package:aride/domain/usecases/term/accept_term_usecase.dart';
import 'package:aride/domain/usecases/term/check_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_general_term_usecase.dart';
import 'package:aride/domain/usecases/term/get_terms_usecase.dart';
import 'package:aride/domain/repositories/fiscal_documents_repository.dart';
import 'package:aride/domain/usecases/vehicle/delete_vehicle_usecase.dart';
import 'package:aride/domain/usecases/vehicle/get_vehicles_list_usecase.dart';
import 'package:aride/domain/usecases/vehicle/read_invoice_usecase.dart';
import 'package:aride/domain/usecases/vehicle/register_vehicle_usecase.dart';
import 'package:aride/domain/usecases/vehicle/update_vehicle_usecase.dart';
import 'package:aride/domain/usecases/auth/disable_remember_me_usecase.dart';
import 'package:aride/domain/usecases/auth/enable_remember_me_usecase.dart';
import 'package:aride/domain/usecases/auth/get_remember_me_usecase.dart';
import 'package:aride/domain/usecases/schedule_service/get_service_types_usecase.dart';
import 'package:aride/domain/usecases/schedule_service/get_store_services_usecase.dart';
import 'package:aride/domain/usecases/schedule_service/get_other_service_types_usecase.dart';
import 'package:aride/domain/usecases/banner/get_banners_usecase.dart';
import 'package:aride/domain/usecases/banner/post_banner_event_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_address_positions_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_history_position_usecase.dart';
import 'package:aride/domain/usecases/tracking/get_last_positions_usecase.dart';
import 'package:aride/domain/usecases/rule/enable_anchor_usecase.dart';
import 'package:aride/domain/usecases/rule/disable_anchor_usecase.dart';

class InjectionUseCases {
	static void registerAuthUseCases() {
		getIt
			..registerFactory(
				() => LoginUserUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => GetLoginEmailUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => GenerateClientCredentialUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => LogoutUserUseCase(
					authRepository: getIt<AuthRepository>(),
					vehicleRepository: getIt<VehicleRepository>()
				)
			)
			..registerFactory(
				() => RefreshTokenUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => GetSessionUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => SendResetPasswordUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => RegisterUserUseCase(
					userRepository: getIt<UserRepository>(),
					authRepository: getIt<AuthRepository>()
				)
			)
			..registerFactory(
				() => EnableRememberMeUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => DisableRememberMeUseCase(getIt<AuthRepository>())
			)
			..registerFactory(
				() => GetRememberMeUseCase(getIt<AuthRepository>())
			);
	}

	static void registerBiometricUseCases() {
		getIt
			..registerFactory(
				() => CanAuthenticateWithBiometricsUseCase(getIt<BiometricAuthRepository>())
			)
			..registerFactory(
				() => AuthenticateWithBiometricsUseCase(getIt<BiometricAuthRepository>())
			)
			..registerFactory(
				() => GetBiometricCredentialsUseCase(getIt<BiometricAuthRepository>())
			)
			..registerFactory(
				() => HasBiometricCredentialsUseCase(getIt<BiometricAuthRepository>())
			)
			..registerFactory(
				() => SaveBiometricCredentialsUseCase(getIt<BiometricAuthRepository>())
			)
			..registerFactory(
				() => ClearBiometricCredentialsUseCase(getIt<BiometricAuthRepository>())
			);
	}

	static void registerVehicleUseCases() {
		getIt
			..registerFactory(
				() => GetVehiclesListUseCase(getIt<VehicleRepository>())
			)
			..registerFactory(
				() => RegisterVehicleUseCase(getIt<VehicleRepository>())
			)
			..registerFactory(
				() => UpdateVehicleUseCase(getIt<VehicleRepository>())
			)
			..registerFactory(
				() => DeleteVehicleUseCase(getIt<VehicleRepository>())
			)
			..registerFactory(
				() => ReadInvoiceUseCase(getIt<FiscalDocumentsRepository>())
			);
	}

	static void registerEquipmentUseCases() {
		getIt
			..registerFactory(
				() => GetEquipmentModelsUseCase(getIt<EquipmentModelsRepository>())
			)
			..registerFactory(
				() => GetEquipmentTypesUseCase(getIt<EquipmentModelsRepository>())
			);
	}

	static void registerNotificationUseCases() {
		getIt
			..registerFactory(
				() => LoadNotificationsUseCase(getIt<NotificationRepository>())
			)
			..registerFactory(
				() => AddNotificationUseCase(getIt<NotificationRepository>())
			)
			..registerFactory(
				() => ReadNotificationUseCase(getIt<NotificationRepository>())
			)
			..registerFactory(
				() => ClearAllNotificationsUseCase(getIt<NotificationRepository>())
			)
			..registerFactory(
				() => SaveNotificationUseCase(getIt<NotificationRepository>())
			);
	}

	static void registerCreditCardUseCases() {
		getIt
			..registerFactory(
				() => GetCreditCardsListUseCase(getIt<CreditCardRepository>())
			)
			..registerFactory(
				() => DeleteCreditCardUseCase(getIt<CreditCardRepository>())
			)
			..registerFactory(
				() => AddCreditCardPagarMeUseCase(getIt<CreditCardRepository>())
			)
			..registerFactory(
				() => SaveCreditCardUseCase(getIt<CreditCardRepository>())
			);
	}

	static void registerOnboardingUseCases() {
		getIt
			..registerFactory(
				() => GetOnboardingStatusUseCase(getIt<OnboardingRepository>())
			)
			..registerFactory(
				() => CompleteOnboardingUseCase(getIt<OnboardingRepository>())
			);
	}

	static void registerContractUseCases() {
		getIt
			..registerFactory(
				() => GetMyContractsListByVehicleUseCase(getIt<ContractsRepository>())
			)
			..registerFactory(
				() => GetContractInvoicesListUsecase(getIt<PaymentRepository>())
			)
			..registerFactory(
				() => GetMyContractByHashIdUseCase(getIt<ContractsRepository>())
			)
			..registerFactory(
				() => SetContractCardUseCase(getIt<ContractsRepository>())
			)
			..registerFactory(
				() => GetMyContractsListUseCase(getIt<ContractsRepository>())
			)
			..registerFactory(
				() => GetContractProductsUseCase(getIt<ContractsRepository>())
			);
	}

	static void registerUncategorizedUseCases() {
		getIt
			..registerFactory(
				() => GetStoreListUseCase(getIt<StoreRepository>())
			)
			..registerFactory(
				() => GetOficinaStoreListUseCase(getIt<OficinaStoreRepository>())
			)
			..registerFactory(
				() => GetSupportListUseCase(getIt<SupportRepository>())
			)
			..registerFactory(
				() => GetArideParkBenefitsUseCase(getIt<ArideParkRepository>())
			)
			..registerFactory(
				() => GetBenefitsListUseCase(getIt<ClubsRepository>())
			)
			..registerFactory(
				() => GeneratePixChargeUseCase(getIt<InvoicesRepository>())
			)
			..registerFactory(
				() => SaveDeviceTokenUseCase(getIt<UserRepository>())
			)
			..registerFactory(
				() => GetZipCodeUseCase(getIt<ZipCodeRepository>())
			)
			..registerFactory(
				() => GetBannersUseCase(getIt<BannerRepository>())
			)
			..registerFactory(
				() => PostBannerEventUseCase(getIt<BannerRepository>())
			);
	}

	static void registerTermUseCases() {
		getIt
			..registerFactory(
				() => GetTermsUseCase(getIt<TermsRepository>())
			)
			..registerFactory(
				() => CheckTermUseCase(getIt<TermsRepository>())
			)
			..registerFactory(
				() => AcceptTermUseCase(getIt<TermsRepository>())
			)
			..registerFactory(
				() => GetGeneralTermUseCase(getIt<TermsRepository>())
			);
	}

	static void registerScheduleServiceUseCases() {
		getIt
			..registerFactory(
				() => GetServiceTypesUseCase(getIt<ServiceTypeRepository>())
			)
			..registerFactory(
				() => GetOtherServiceTypesUseCase(getIt<ServiceTypeRepository>())
			)
			..registerFactory(
				() => GetAvailableSlotsUseCase(getIt<AppointmentRepository>())
			)
			..registerFactory(
				() => SubmitScheduleServiceUseCase(getIt<AppointmentRepository>())
			)
			..registerFactory(
				() => GetServiceHistoryUseCase(getIt<ServiceHistoryRepository>())
			)
			..registerFactory(
				() => GetServiceOrderDetailsUseCase(getIt<ServiceHistoryRepository>())
			)
			..registerFactory(
				() => GetOpenServiceOrdersUseCase(getIt<ServiceHistoryRepository>())
			)
			..registerFactory(
				() => GetAppointmentsUseCase(getIt<AppointmentRepository>())
			)
			..registerFactory(
				() => CancelAppointmentUseCase(getIt<AppointmentRepository>())
			)
			..registerFactory(
				() => RespondRescheduleUseCase(getIt<AppointmentRepository>())
			)
			..registerFactory(
				() => GetNextRevisionUseCase(getIt<ServiceHistoryRepository>())
			)
			..registerFactory(
				() => GetStoreServicesUseCase(getIt<OficinaStoreRepository>())
			)
			..registerFactory(
				() => GetQuotesUseCase(getIt<ServiceQuoteRepository>())
			)
			..registerFactory(
				() => GetQuoteDetailsUseCase(getIt<ServiceQuoteRepository>())
			)
			..registerFactory(
				() => DecideQuoteUseCase(getIt<ServiceQuoteRepository>())
			);
	}

	static void registerNotificationConsentUseCases() {
		getIt
			..registerFactory(
				() => ShouldShowNotificationConsentUseCase(
					getIt<NotificationConsentRepository>()
				)
			)
			..registerFactory(
				() => MarkNotificationConsentAsShownUseCase(
					getIt<NotificationConsentRepository>()
				)
			);
	}

	static void registerTrackingUseCases() {
		getIt
			..registerFactory(
				() => GetAddressPositionsUseCase(getIt<TrackingRepository>())
			)
			..registerFactory(
				() => GetHistoryPositionUseCase(getIt<TrackingRepository>())
			)
			..registerFactory(
				() => GetLastPositionsUseCase(getIt<TrackingRepository>())
			);
	}

	static void registerRuleUseCases() {
		getIt
			..registerFactory(
				() => EnableAnchorUseCase(getIt<RuleRepository>())
			)
			..registerFactory(
				() => DisableAnchorUseCase(getIt<RuleRepository>())
			);
	}
}
