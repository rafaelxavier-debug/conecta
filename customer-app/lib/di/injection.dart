import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/domain/constants/oficina_constants.dart';
import 'package:aride/domain/constants/marketing_constants.dart';

import 'package:aride/di/injection_usecases.dart';
import 'package:aride/di/injection_viewmodels.dart';

import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/data/network/providers/token_provider.dart';
import 'package:aride/data/network/pagarme_api_client.dart';

import 'package:aride/data/repositories/auth_repository_impl.dart';
import 'package:aride/data/repositories/store_repository_impl.dart';
import 'package:aride/data/repositories/oficina_store_repository_impl.dart';
import 'package:aride/data/repositories/service_history_repository_impl.dart';
import 'package:aride/data/repositories/service_quote_repository_impl.dart';
import 'package:aride/data/repositories/equipment_models_repository_impl.dart';
import 'package:aride/data/repositories/onboarding_repository_impl.dart';
import 'package:aride/data/repositories/support_repository_impl.dart';
import 'package:aride/data/repositories/user_repository_impl.dart';
import 'package:aride/data/repositories/notification_repository_impl.dart';
import 'package:aride/data/repositories/notification_consent_repository_impl.dart';
import 'package:aride/data/repositories/aride_park_repository_impl.dart';
import 'package:aride/data/repositories/clubs_repository_impl.dart';
import 'package:aride/data/repositories/contracts_repository_impl.dart';
import 'package:aride/data/repositories/vehicles_repository_impl.dart';
import 'package:aride/data/repositories/credit_card_repository_impl.dart';
import 'package:aride/data/repositories/payment_repository_impl.dart';
import 'package:aride/data/repositories/invoices_repository_impl.dart';
import 'package:aride/data/repositories/fiscal_documents_repository_impl.dart';
import 'package:aride/data/repositories/zipcode_repository_impl.dart';
import 'package:aride/data/repositories/terms_repository_impl.dart';
import 'package:aride/data/repositories/service_type_repository_impl.dart';
import 'package:aride/data/repositories/appointment_repository_impl.dart';
import 'package:aride/data/repositories/biometric_auth_repository_impl.dart';
import 'package:aride/data/repositories/banner_repository_impl.dart';
import 'package:aride/data/repositories/tracking_repository_impl.dart';
import 'package:aride/data/repositories/rule_repository_impl.dart';

import 'package:aride/data/datasources/vehicles_local_datasource_impl.dart';
import 'package:aride/data/datasources/vehicles_remote_datasource_impl.dart';

import 'package:aride/domain/repositories/auth_repository.dart';
import 'package:aride/domain/repositories/store_repository.dart';
import 'package:aride/domain/repositories/oficina_store_repository.dart';
import 'package:aride/domain/repositories/service_history_repository.dart';
import 'package:aride/domain/repositories/service_quote_repository.dart';
import 'package:aride/domain/repositories/equipment_models_repository.dart';
import 'package:aride/domain/repositories/onboarding_repository.dart';
import 'package:aride/domain/repositories/notification_repository.dart';
import 'package:aride/domain/repositories/notification_consent_repository.dart';
import 'package:aride/domain/repositories/aride_park_repository.dart';
import 'package:aride/domain/repositories/clubs_repository.dart';
import 'package:aride/domain/repositories/support_repository.dart';
import 'package:aride/domain/repositories/user_repository.dart';
import 'package:aride/domain/repositories/contracts_repository.dart';
import 'package:aride/domain/repositories/fiscal_documents_repository.dart';
import 'package:aride/domain/repositories/vehicle_repository.dart';
import 'package:aride/domain/repositories/credit_card_repository.dart';
import 'package:aride/domain/repositories/payment_repository.dart';
import 'package:aride/domain/repositories/invoices_repository.dart';
import 'package:aride/domain/repositories/zipcode_repository.dart';
import 'package:aride/domain/repositories/terms_repository.dart';
import 'package:aride/domain/repositories/service_type_repository.dart';
import 'package:aride/domain/repositories/appointment_repository.dart';
import 'package:aride/domain/repositories/biometric_auth_repository.dart';
import 'package:aride/domain/repositories/banner_repository.dart';
import 'package:aride/domain/repositories/tracking_repository.dart';
import 'package:aride/domain/repositories/rule_repository.dart';
import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/domain/usecases/auth/get_session_usecase.dart';
import 'package:aride/domain/usecases/auth/refresh_token_usecase.dart';
import 'package:aride/domain/usecases/auth/generate_client_credential_usecase.dart';
import 'package:aride/domain/usecases/auth/logout_user_usecase.dart';

import 'package:aride/domain/datasources/vehicles_local_datasource.dart';
import 'package:aride/domain/datasources/vehicles_remote_datasource.dart';

import 'package:aride/data/network/validators/token_validator.dart';

import 'package:aride/app/service/badge_update_service.dart';
import 'package:aride/app/service/analytics_service.dart';
import 'package:aride/app/service/push_notification_service.dart';
import 'package:aride/app/service/selected_vehicle_service.dart';
import 'package:aride/app/service/vehicles_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies(AppConfig appConfig) async {
	_registerAppConfig(appConfig);
	_registerServices();
	_registerToken();
	_registerNetwork();
	await _registerPreferences();
	_registerBoxes();
	_registerDataSources();
	_registerRepositories(appConfig);
	_registerUseCases();
	_registerViewModels();
}

void _registerAppConfig(AppConfig appConfig) {
	if (getIt.isRegistered<AppConfig>()) {
		getIt.unregister<AppConfig>();
	}

	getIt.registerSingleton<AppConfig>(appConfig);
}

void _registerServices() {
	getIt
		..registerLazySingleton<PushNotificationService>(
			() => PushNotificationService()
		)
		..registerLazySingleton<BadgeUpdateService>(() => BadgeUpdateService())
		..registerLazySingleton<AnalyticsService>(
			() => AnalyticsService(FirebaseAnalytics.instance)
		)
		..registerLazySingleton<SelectedVehicleService>(
			() => SelectedVehicleService()
		)
		..registerLazySingleton<VehiclesService>(() => VehiclesService())
		..registerLazySingleton<FlutterSecureStorage>(
			() => const FlutterSecureStorage()
		)
		..registerLazySingleton<LocalAuthentication>(() => LocalAuthentication());
}

void _registerToken() {
	getIt.registerLazySingleton<TokenProvider>(
		() => TokenProvider(
			validator: TokenValidator(),
			getSessionBuilder: () => getIt<GetSessionUseCase>(),
			refreshTokenBuilder: () => getIt<RefreshTokenUseCase>(),
			generateClientCredentialBuilder: () =>
				getIt<GenerateClientCredentialUseCase>(),
			logoutUserBuilder: () => getIt<LogoutUserUseCase>()
		)
	);
}

void _registerNetwork() {
	getIt
		..registerLazySingleton<DioApiClient>(
			() => DioApiClient(
				baseUrl: getIt<AppConfig>().apiUrl,
				tokenProvider: getIt<TokenProvider>()
			)
		)
		// Client dedicado ao módulo de oficina (nossa API), reaproveitando o
		// TokenProvider. Resolvido por instanceName. User-Agent próprio (não
		// navegador) identifica o client e evita interstícios de túnel/CDN.
		..registerLazySingleton<DioApiClient>(
			() => DioApiClient(
				baseUrl: getIt<AppConfig>().oficinaApiUrl,
				tokenProvider: getIt<TokenProvider>(),
				extraHeaders: const {'User-Agent': 'MotoChefeConecta-Oficina/1.0'}
			),
			instanceName: oficinaApiClientInstance
		)
		// Client dedicado à API de marketing (banners). Reutiliza o TokenProvider.
		..registerLazySingleton<DioApiClient>(
			() => DioApiClient(
				baseUrl: getIt<AppConfig>().marketingApiUrl,
				tokenProvider: getIt<TokenProvider>(),
			),
			instanceName: MarketingConstants.marketingApiClientInstance
		)
		..registerLazySingleton<DioApiClient>(
			() => DioApiClient(
				baseUrl: getIt<AppConfig>().trackingApiUrl,
				tokenProvider: getIt<TokenProvider>()
			),
			instanceName: StringConstants.trackingApiClientInstanceName
		)
		..registerLazySingleton<PagarMeApiClient>(() => PagarMeApiClient());
}

Future<void> _registerPreferences() async {
	final SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
	getIt.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
}

void _registerBoxes() {
	getIt.registerLazySingleton<Box<String>>(
		() => Hive.box<String>(VehiclesLocalDataSource.boxVehicles),
		instanceName: VehiclesLocalDataSource.boxVehicles
	);
}

void _registerDataSources() {
	getIt
		..registerLazySingleton<VehiclesRemoteDataSource>(
			() => VehiclesRemoteDataSourceImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<VehiclesLocalDataSource>(
			() => VehiclesLocalDataSourceImpl(
				getIt<Box<String>>(instanceName: VehiclesLocalDataSource.boxVehicles)
			)
		);
}

void _registerRepositories(AppConfig appConfig) {
	getIt
		..registerLazySingleton<AuthRepository>(
			() => AuthRepositoryImpl(
				getIt<DioApiClient>(),
				getIt<SharedPreferences>(),
				appConfig.realm,
				appConfig.clientId
			)
		)
		..registerLazySingleton<BiometricAuthRepository>(
			() => BiometricAuthRepositoryImpl(
				getIt<FlutterSecureStorage>(),
				getIt<LocalAuthentication>()
			)
		)
		..registerLazySingleton<UserRepository>(
			() => UserRepositoryImpl(
				getIt<DioApiClient>(),
				appConfig.realm,
				appConfig.clientId
			)
		)
		..registerLazySingleton<EquipmentModelsRepository>(
			() => EquipmentModelsRepositoryImpl(
				getIt<DioApiClient>(),
				appConfig.manufacturerId
			)
		)
		..registerLazySingleton<OnboardingRepository>(
			() => OnboardingRepositoryImpl(getIt<SharedPreferences>()),
		)
		..registerLazySingleton<StoreRepository>(
			() => StoreRepositoryImpl(
				getIt<DioApiClient>(),
				appConfig.bussinessPartnerId
			)
		)
		..registerLazySingleton<OficinaStoreRepository>(
			() => OficinaStoreRepositoryImpl(
				getIt<DioApiClient>(instanceName: oficinaApiClientInstance)
			)
		)
		..registerLazySingleton<ServiceHistoryRepository>(
			() => ServiceHistoryRepositoryImpl(
				getIt<DioApiClient>(instanceName: oficinaApiClientInstance)
			)
		)
		..registerLazySingleton<ServiceQuoteRepository>(
			() => ServiceQuoteRepositoryImpl(
				getIt<DioApiClient>(instanceName: oficinaApiClientInstance)
			)
		)
		..registerLazySingleton<SupportRepository>(
			() => SupportRepositoryImpl(appConfig.supportList)
		)
		..registerLazySingleton<NotificationRepository>(
			() => NotificationRepositoryImpl(getIt<SharedPreferences>())
		)
		..registerLazySingleton<NotificationConsentRepository>(
			() => NotificationConsentRepositoryImpl(getIt<SharedPreferences>())
		)
		..registerLazySingleton<ArideParkRepository>(
			() => ArideParkRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<ClubsRepository>(
			() => ClubsRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<ContractsRepository>(
			() => ContractsRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<VehicleRepository>(
			() => VehiclesRepositoryImpl(
				remote: getIt<VehiclesRemoteDataSource>(),
				local: getIt<VehiclesLocalDataSource>()
			)
		)
		..registerLazySingleton<PaymentRepository>(
			() => PaymentRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<InvoicesRepository>(
			() => InvoicesRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<CreditCardRepository>(
			() => CreditCardRepositoryImpl(
				getIt<DioApiClient>(),
				getIt<PagarMeApiClient>()
			)
		)
		..registerLazySingleton<ZipCodeRepository>(
			() => ZipCodeRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<TermsRepository>(
			() => TermsRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<ServiceTypeRepository>(
			() => ServiceTypeRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<AppointmentRepository>(
			() => AppointmentRepositoryImpl(
				getIt<DioApiClient>(instanceName: oficinaApiClientInstance)
			),
		)
		..registerLazySingleton<FiscalDocumentsRepository>(
			() => FiscalDocumentsRepositoryImpl(getIt<DioApiClient>())
		)
		..registerLazySingleton<BannerRepository>(
			() => BannerRepositoryImpl(
				getIt<DioApiClient>(
					instanceName: MarketingConstants.marketingApiClientInstance
				)
			)
		)
		..registerLazySingleton<TrackingRepository>(
			() => TrackingRepositoryImpl(
				getIt<DioApiClient>(
					instanceName: StringConstants.trackingApiClientInstanceName
				)
			)
		)
		..registerLazySingleton<RuleRepository>(
			() => RuleRepositoryImpl(
				getIt<DioApiClient>(
					instanceName: StringConstants.trackingApiClientInstanceName
				)
			)
		);
}

void _registerUseCases() {
	InjectionUseCases.registerAuthUseCases();
	InjectionUseCases.registerBiometricUseCases();
	InjectionUseCases.registerVehicleUseCases();
	InjectionUseCases.registerEquipmentUseCases();
	InjectionUseCases.registerNotificationUseCases();
	InjectionUseCases.registerNotificationConsentUseCases();
	InjectionUseCases.registerCreditCardUseCases();
	InjectionUseCases.registerOnboardingUseCases();
	InjectionUseCases.registerContractUseCases();
	InjectionUseCases.registerUncategorizedUseCases();
	InjectionUseCases.registerTermUseCases();
	InjectionUseCases.registerScheduleServiceUseCases();
	InjectionUseCases.registerTrackingUseCases();
	InjectionUseCases.registerRuleUseCases();
}

void _registerViewModels() {
	InjectionViewModels.registerPageViewModels();
}
