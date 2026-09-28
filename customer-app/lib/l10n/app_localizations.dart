import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('pt')];

  /// No description provided for @loginTitle.
  ///
  /// In pt, this message translates to:
  /// **'Fazer login'**
  String get loginTitle;

  /// No description provided for @loginDescription.
  ///
  /// In pt, this message translates to:
  /// **'Digite abaixo o seu e-mail e senha'**
  String get loginDescription;

  /// No description provided for @loginInputEmail.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get loginInputEmail;

  /// No description provided for @loginInputPassword.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get loginInputPassword;

  /// No description provided for @loginButtonEnter.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get loginButtonEnter;

  /// No description provided for @loginButtonForgotMyPassword.
  ///
  /// In pt, this message translates to:
  /// **'Esqueci minha senha'**
  String get loginButtonForgotMyPassword;

  /// No description provided for @loginCheckBoxKeepConnected.
  ///
  /// In pt, this message translates to:
  /// **'Manter logado'**
  String get loginCheckBoxKeepConnected;

  /// No description provided for @loginValidatorEmptyEmail.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite seu e-mail'**
  String get loginValidatorEmptyEmail;

  /// No description provided for @loginValidatorEmptyPassword.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite sua senha'**
  String get loginValidatorEmptyPassword;

  /// No description provided for @loginValidatorInvalidEmail.
  ///
  /// In pt, this message translates to:
  /// **'Digite um e-mail válido'**
  String get loginValidatorInvalidEmail;

  /// No description provided for @loginValidatorInvalidPassword.
  ///
  /// In pt, this message translates to:
  /// **'A senha deve ter entre 6 e 20 caracteres'**
  String get loginValidatorInvalidPassword;

  /// No description provided for @loginTextDontHaveAnAccount.
  ///
  /// In pt, this message translates to:
  /// **'Não tem uma conta?'**
  String get loginTextDontHaveAnAccount;

  /// No description provided for @loginLinkCreateAccount.
  ///
  /// In pt, this message translates to:
  /// **'Criar conta'**
  String get loginLinkCreateAccount;

  /// No description provided for @loginRememberMe.
  ///
  /// In pt, this message translates to:
  /// **'Lembrar-me'**
  String get loginRememberMe;

  /// No description provided for @loginBiometricAuthLocalizedReason.
  ///
  /// In pt, this message translates to:
  /// **'Autentique-se para entrar na sua conta'**
  String get loginBiometricAuthLocalizedReason;

  /// No description provided for @loginBiometricConsentDescription.
  ///
  /// In pt, this message translates to:
  /// **'Deseja ativar a autenticação biométrica para entrar mais rápido nas próximas vezes?'**
  String get loginBiometricConsentDescription;

  /// No description provided for @loginBiometricConsentEnable.
  ///
  /// In pt, this message translates to:
  /// **'Ativar biometria'**
  String get loginBiometricConsentEnable;

  /// No description provided for @loginBiometricConsentNotNow.
  ///
  /// In pt, this message translates to:
  /// **'Agora não'**
  String get loginBiometricConsentNotNow;

  /// No description provided for @loginBiometricIosLockOut.
  ///
  /// In pt, this message translates to:
  /// **'Autenticação biométrica desativada. Bloqueie e desbloqueie a tela para reativá-la.'**
  String get loginBiometricIosLockOut;

  /// No description provided for @loginBiometricIosGoToSettingsButton.
  ///
  /// In pt, this message translates to:
  /// **'Ir para ajustes'**
  String get loginBiometricIosGoToSettingsButton;

  /// No description provided for @loginBiometricIosGoToSettingsDescription.
  ///
  /// In pt, this message translates to:
  /// **'A biometria não está configurada. Ative o Touch ID ou Face ID nos ajustes.'**
  String get loginBiometricIosGoToSettingsDescription;

  /// No description provided for @loginBiometricIosCancelButton.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get loginBiometricIosCancelButton;

  /// No description provided for @loginBiometricIosLocalizedFallbackTitle.
  ///
  /// In pt, this message translates to:
  /// **'Usar código'**
  String get loginBiometricIosLocalizedFallbackTitle;

  /// No description provided for @loginBiometricAndroidBiometricHint.
  ///
  /// In pt, this message translates to:
  /// **'Use sua biometria'**
  String get loginBiometricAndroidBiometricHint;

  /// No description provided for @loginBiometricAndroidBiometricNotRecognized.
  ///
  /// In pt, this message translates to:
  /// **'Não reconhecido. Tente novamente.'**
  String get loginBiometricAndroidBiometricNotRecognized;

  /// No description provided for @loginBiometricAndroidBiometricRequiredTitle.
  ///
  /// In pt, this message translates to:
  /// **'Biometria necessária'**
  String get loginBiometricAndroidBiometricRequiredTitle;

  /// No description provided for @loginBiometricAndroidBiometricSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Autenticado'**
  String get loginBiometricAndroidBiometricSuccess;

  /// No description provided for @loginBiometricAndroidCancelButton.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get loginBiometricAndroidCancelButton;

  /// No description provided for @loginBiometricAndroidDeviceCredentialsRequiredTitle.
  ///
  /// In pt, this message translates to:
  /// **'Bloqueio de tela necessário'**
  String get loginBiometricAndroidDeviceCredentialsRequiredTitle;

  /// No description provided for @loginBiometricAndroidDeviceCredentialsSetupDescription.
  ///
  /// In pt, this message translates to:
  /// **'Configure PIN, padrão ou senha no aparelho.'**
  String get loginBiometricAndroidDeviceCredentialsSetupDescription;

  /// No description provided for @loginBiometricAndroidGoToSettingsButton.
  ///
  /// In pt, this message translates to:
  /// **'Ir para configurações'**
  String get loginBiometricAndroidGoToSettingsButton;

  /// No description provided for @loginBiometricAndroidGoToSettingsDescription.
  ///
  /// In pt, this message translates to:
  /// **'A biometria não está configurada. Acesse Configurações > Segurança para ativá-la.'**
  String get loginBiometricAndroidGoToSettingsDescription;

  /// No description provided for @loginBiometricAndroidSignInTitle.
  ///
  /// In pt, this message translates to:
  /// **'Autenticação necessária'**
  String get loginBiometricAndroidSignInTitle;

  /// No description provided for @loginTextIsNotClient.
  ///
  /// In pt, this message translates to:
  /// **'Ainda não é cliente?'**
  String get loginTextIsNotClient;

  /// No description provided for @loginTextRequestQuote.
  ///
  /// In pt, this message translates to:
  /// **'Solicite sua cotação'**
  String get loginTextRequestQuote;

  /// No description provided for @registerValidatorEmptyName.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite seu nome'**
  String get registerValidatorEmptyName;

  /// No description provided for @registerValidatorEmptyLastName.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite seu sobrenome'**
  String get registerValidatorEmptyLastName;

  /// No description provided for @registerValidatorEmptyPhone.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite seu telefone'**
  String get registerValidatorEmptyPhone;

  /// No description provided for @registerValidatorEmptyBirthDate.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite sua data de nascimento'**
  String get registerValidatorEmptyBirthDate;

  /// No description provided for @registerDescription.
  ///
  /// In pt, this message translates to:
  /// **'Precisamos de alguns dados para realizar o seu cadastro.'**
  String get registerDescription;

  /// No description provided for @registerValidatorInvalidName.
  ///
  /// In pt, this message translates to:
  /// **'Digite um nome válido'**
  String get registerValidatorInvalidName;

  /// No description provided for @registerValidatorInvalidLastName.
  ///
  /// In pt, this message translates to:
  /// **'Digite um sobrenome válido'**
  String get registerValidatorInvalidLastName;

  /// No description provided for @registerValidatorShortName.
  ///
  /// In pt, this message translates to:
  /// **'O nome deve ter mais de 3 caracteres'**
  String get registerValidatorShortName;

  /// No description provided for @registerValidatorShortLastName.
  ///
  /// In pt, this message translates to:
  /// **'O sobrenome deve ter mais de 3 caracteres'**
  String get registerValidatorShortLastName;

  /// No description provided for @registerValidatorInvalidPhone.
  ///
  /// In pt, this message translates to:
  /// **'Telefone inválido'**
  String get registerValidatorInvalidPhone;

  /// No description provided for @registerValidatorInvalidBirthDate.
  ///
  /// In pt, this message translates to:
  /// **'Digite uma data de nascimento válida'**
  String get registerValidatorInvalidBirthDate;

  /// No description provided for @registerValidatorInvalidCPF.
  ///
  /// In pt, this message translates to:
  /// **'Digite um CPF válido'**
  String get registerValidatorInvalidCPF;

  /// No description provided for @registerSocialNameDescription.
  ///
  /// In pt, this message translates to:
  /// **'O nome social é escolhido por pessoas cujo nome civil não reflete sua identidade de gênero conforme direito assegurado pelo Decreto 8727/16.'**
  String get registerSocialNameDescription;

  /// No description provided for @registerSocialNameCheckBox.
  ///
  /// In pt, this message translates to:
  /// **'Tenho um nome social e desejo usá-lo.'**
  String get registerSocialNameCheckBox;

  /// No description provided for @registerValidatorEmptyCpf.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite seu CPF'**
  String get registerValidatorEmptyCpf;

  /// No description provided for @registerValidatorInvalidCpf.
  ///
  /// In pt, this message translates to:
  /// **'CPF inválido'**
  String get registerValidatorInvalidCpf;

  /// No description provided for @registerValidatorEmptyGender.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, selecione o gênero'**
  String get registerValidatorEmptyGender;

  /// No description provided for @registerPasswordTitle.
  ///
  /// In pt, this message translates to:
  /// **'Crie uma senha seguindo os critérios abaixo.'**
  String get registerPasswordTitle;

  /// No description provided for @registerCivilFirstName.
  ///
  /// In pt, this message translates to:
  /// **'Nome civil'**
  String get registerCivilFirstName;

  /// No description provided for @registerCivilLastName.
  ///
  /// In pt, this message translates to:
  /// **'Sobrenome civil'**
  String get registerCivilLastName;

  /// No description provided for @registerSocialFirstName.
  ///
  /// In pt, this message translates to:
  /// **'Nome social'**
  String get registerSocialFirstName;

  /// No description provided for @registerCivilFieldHint.
  ///
  /// In pt, this message translates to:
  /// **'Este campo deve ser preenchido conforme o seu registro civil.'**
  String get registerCivilFieldHint;

  /// No description provided for @registerGenderInfoText.
  ///
  /// In pt, this message translates to:
  /// **'Para os processos internos do seguro, as opções de gênero disponíveis estão limitadas a \'Feminino\' e \'Masculino\'. Isso ocorre porque os processos e cálculos do seguro, incluindo análises de risco e cumprimento de normativas, dependem dessas categorias binárias específicas, conforme exigido por normas regulamentares. \n\nSabemos que identidade de gênero é muito mais ampla e valorizamos todas as formas de expressão e reconhecimento pessoal.'**
  String get registerGenderInfoText;

  /// No description provided for @password.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get password;

  /// No description provided for @passwordRepeat.
  ///
  /// In pt, this message translates to:
  /// **'Repetir senha'**
  String get passwordRepeat;

  /// No description provided for @passwordValidatorEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Informe uma senha'**
  String get passwordValidatorEmpty;

  /// No description provided for @passwordValidatorRequirements.
  ///
  /// In pt, this message translates to:
  /// **'A senha não atende aos requisitos mínimos'**
  String get passwordValidatorRequirements;

  /// No description provided for @passwordValidatorConfirmEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Confirme sua senha'**
  String get passwordValidatorConfirmEmpty;

  /// No description provided for @passwordValidatorConfirmMismatch.
  ///
  /// In pt, this message translates to:
  /// **'As senhas não coincidem'**
  String get passwordValidatorConfirmMismatch;

  /// No description provided for @passwordRuleLength.
  ///
  /// In pt, this message translates to:
  /// **'8 caracteres'**
  String get passwordRuleLength;

  /// No description provided for @passwordRuleUppercase.
  ///
  /// In pt, this message translates to:
  /// **'Letras maiúsculas'**
  String get passwordRuleUppercase;

  /// No description provided for @passwordRuleLowercase.
  ///
  /// In pt, this message translates to:
  /// **'Letras minúsculas'**
  String get passwordRuleLowercase;

  /// No description provided for @passwordRuleNumber.
  ///
  /// In pt, this message translates to:
  /// **'Número'**
  String get passwordRuleNumber;

  /// No description provided for @passwordRuleSpecial.
  ///
  /// In pt, this message translates to:
  /// **'Caracteres especiais'**
  String get passwordRuleSpecial;

  /// No description provided for @passwordRecoverTitle.
  ///
  /// In pt, this message translates to:
  /// **'Recuperar senha'**
  String get passwordRecoverTitle;

  /// No description provided for @passwordRecoverFormHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite seu e-mail cadastrado'**
  String get passwordRecoverFormHint;

  /// No description provided for @passwordRecoverButtonSend.
  ///
  /// In pt, this message translates to:
  /// **'Enviar'**
  String get passwordRecoverButtonSend;

  /// No description provided for @passwordRecoverHelperText.
  ///
  /// In pt, this message translates to:
  /// **'Você receberá um link no e-mail para redefinir sua senha.'**
  String get passwordRecoverHelperText;

  /// No description provided for @passwordRecoverSendResetFailure.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível enviar o e-mail de redefinição de senha. Tente novamente.'**
  String get passwordRecoverSendResetFailure;

  /// No description provided for @passwordRecoverSendResetSuccess.
  ///
  /// In pt, this message translates to:
  /// **'E-mail de redefinição de senha enviado com sucesso.\nVerifique sua caixa de entrada.'**
  String get passwordRecoverSendResetSuccess;

  /// No description provided for @passwordResetTitle.
  ///
  /// In pt, this message translates to:
  /// **'Redefinir senha'**
  String get passwordResetTitle;

  /// No description provided for @passwordResetInputNewPassword.
  ///
  /// In pt, this message translates to:
  /// **'Nova senha'**
  String get passwordResetInputNewPassword;

  /// No description provided for @passwordResetInputConfirmPassword.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar sua nova senha'**
  String get passwordResetInputConfirmPassword;

  /// No description provided for @passwordResetInputNewPasswordHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite sua nova senha'**
  String get passwordResetInputNewPasswordHint;

  /// No description provided for @passwordResetInputConfirmPasswordHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite novamente sua nova senha'**
  String get passwordResetInputConfirmPasswordHint;

  /// No description provided for @passwordResetButtonSave.
  ///
  /// In pt, this message translates to:
  /// **'Salvar senha'**
  String get passwordResetButtonSave;

  /// No description provided for @passwordResetSuccessTitle.
  ///
  /// In pt, this message translates to:
  /// **'Senha redefinida com sucesso!'**
  String get passwordResetSuccessTitle;

  /// No description provided for @passwordResetEmptyConfirmPassword.
  ///
  /// In pt, this message translates to:
  /// **'Confirme sua senha'**
  String get passwordResetEmptyConfirmPassword;

  /// No description provided for @passwordResetInvalidPasswordAndConfirmPassword.
  ///
  /// In pt, this message translates to:
  /// **'As senhas devem ser iguais'**
  String get passwordResetInvalidPasswordAndConfirmPassword;

  /// No description provided for @passwordResetValidationUppercase.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma letra maiúscula'**
  String get passwordResetValidationUppercase;

  /// No description provided for @passwordResetValidationDigit.
  ///
  /// In pt, this message translates to:
  /// **'Insira ao menos um número'**
  String get passwordResetValidationDigit;

  /// No description provided for @passwordResetValidationSpecialCharacter.
  ///
  /// In pt, this message translates to:
  /// **'Insira ao menos um caractere especial'**
  String get passwordResetValidationSpecialCharacter;

  /// No description provided for @passwordResetValidationMinLength.
  ///
  /// In pt, this message translates to:
  /// **'Insira ao menos 6 caracteres'**
  String get passwordResetValidationMinLength;

  /// No description provided for @passwordResetValidationEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Informe uma senha'**
  String get passwordResetValidationEmpty;

  /// No description provided for @returnToLogin.
  ///
  /// In pt, this message translates to:
  /// **'Voltar para o login'**
  String get returnToLogin;

  /// No description provided for @equipmentModelsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Modelos'**
  String get equipmentModelsTitle;

  /// No description provided for @equipmentModelsEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Estamos realizando uma atualização no sistema. Em breve, os modelos estarão disponíveis novamente.'**
  String get equipmentModelsEmpty;

  /// No description provided for @equipmentModelsSpecifications.
  ///
  /// In pt, this message translates to:
  /// **'Especificações'**
  String get equipmentModelsSpecifications;

  /// No description provided for @equipmentModelsVehicleManual.
  ///
  /// In pt, this message translates to:
  /// **'Manual do \nveículo'**
  String get equipmentModelsVehicleManual;

  /// No description provided for @introButtonNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get introButtonNext;

  /// No description provided for @introButtonSkip.
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get introButtonSkip;

  /// No description provided for @introButtonStart.
  ///
  /// In pt, this message translates to:
  /// **'Começar'**
  String get introButtonStart;

  /// No description provided for @introButtonFinish.
  ///
  /// In pt, this message translates to:
  /// **'Concluir'**
  String get introButtonFinish;

  /// No description provided for @introButtonEnter.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get introButtonEnter;

  /// No description provided for @introMainSlide1.
  ///
  /// In pt, this message translates to:
  /// **'Bem vindo à Aride!'**
  String get introMainSlide1;

  /// No description provided for @introMainDescriptionSlide1.
  ///
  /// In pt, this message translates to:
  /// **'Aqui você cuida dos seus\n seguros e benefícios em um só lugar, com praticidade e tranquilidade.'**
  String get introMainDescriptionSlide1;

  /// No description provided for @introMainSlide2.
  ///
  /// In pt, this message translates to:
  /// **'Tudo o que você precisa no\n seu dia a dia'**
  String get introMainSlide2;

  /// No description provided for @introMainSlide2Item1.
  ///
  /// In pt, this message translates to:
  /// **'Veja seus contratos, apólices e coberturas em poucos toques.'**
  String get introMainSlide2Item1;

  /// No description provided for @introMainSlide2Item2.
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe o status dos seus seguros sem complicação.'**
  String get introMainSlide2Item2;

  /// No description provided for @introMainSlide2Item3.
  ///
  /// In pt, this message translates to:
  /// **'Acione nosso atendimento direto pelo app.'**
  String get introMainSlide2Item3;

  /// No description provided for @introMainSlide2Item4.
  ///
  /// In pt, this message translates to:
  /// **'Receba notificações e nunca perca um prazo.'**
  String get introMainSlide2Item4;

  /// No description provided for @introMainSlide3.
  ///
  /// In pt, this message translates to:
  /// **'Conheça a ARIDE PARK:\nSegurança sempre perto de você!'**
  String get introMainSlide3;

  /// No description provided for @introMainDescriptionSlide3.
  ///
  /// In pt, this message translates to:
  /// **'A conveniência de uma assinatura digital com a segurança de uma rede de estacionamentos confiável com'**
  String get introMainDescriptionSlide3;

  /// No description provided for @introMainDescriptionSlide3_2.
  ///
  /// In pt, this message translates to:
  /// **' CONDIÇÕES DIFERENCIADAS.'**
  String get introMainDescriptionSlide3_2;

  /// No description provided for @introMainButtonSlide3.
  ///
  /// In pt, this message translates to:
  /// **'Saiba mais'**
  String get introMainButtonSlide3;

  /// No description provided for @introMainSlide4.
  ///
  /// In pt, this message translates to:
  /// **'Seguros com descontos para quem é Aride'**
  String get introMainSlide4;

  /// No description provided for @introMainSlide4Residential.
  ///
  /// In pt, this message translates to:
  /// **'Residencial'**
  String get introMainSlide4Residential;

  /// No description provided for @introMainSlide4Travel.
  ///
  /// In pt, this message translates to:
  /// **'Viagem'**
  String get introMainSlide4Travel;

  /// No description provided for @introMainSlide4Gamer.
  ///
  /// In pt, this message translates to:
  /// **'Gamer'**
  String get introMainSlide4Gamer;

  /// No description provided for @introMainSlide4PortableEquipment.
  ///
  /// In pt, this message translates to:
  /// **'Equipamentos\nportáteis'**
  String get introMainSlide4PortableEquipment;

  /// No description provided for @introMainSlide4ProfessionalProtection.
  ///
  /// In pt, this message translates to:
  /// **'Proteção\nprofissional'**
  String get introMainSlide4ProfessionalProtection;

  /// No description provided for @introMainButtonSlide4.
  ///
  /// In pt, this message translates to:
  /// **'Confira seus descontos aqui'**
  String get introMainButtonSlide4;

  /// No description provided for @introMainSlide5.
  ///
  /// In pt, this message translates to:
  /// **'Aride Club'**
  String get introMainSlide5;

  /// No description provided for @introMainSlide5Descriptio.
  ///
  /// In pt, this message translates to:
  /// **'Faça parte do Club e proteja seu equipamento de forma inteligente.'**
  String get introMainSlide5Descriptio;

  /// No description provided for @introMainSlide5Item1.
  ///
  /// In pt, this message translates to:
  /// **'Roubo / furto qualificado'**
  String get introMainSlide5Item1;

  /// No description provided for @introMainSlide5Item2.
  ///
  /// In pt, this message translates to:
  /// **'Queda acidental'**
  String get introMainSlide5Item2;

  /// No description provided for @introMainSlide5Item3.
  ///
  /// In pt, this message translates to:
  /// **'Danos de causas externas ou transporte'**
  String get introMainSlide5Item3;

  /// No description provided for @introMainSlide5Item4.
  ///
  /// In pt, this message translates to:
  /// **'Seguro de acidentes pessoais'**
  String get introMainSlide5Item4;

  /// No description provided for @introMainSlide5Item5.
  ///
  /// In pt, this message translates to:
  /// **'Cobertura para bateria'**
  String get introMainSlide5Item5;

  /// No description provided for @introMainSlide5Item6.
  ///
  /// In pt, this message translates to:
  /// **'Central humanizada 24h'**
  String get introMainSlide5Item6;

  /// No description provided for @introFlavorSlide1Title.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo ao app MotoChefe.'**
  String get introFlavorSlide1Title;

  /// No description provided for @introFlavorSlide1Description.
  ///
  /// In pt, this message translates to:
  /// **'Descubra todas as soluções de micro mobilidade urbana que a MotoChefe oferece em um só lugar.'**
  String get introFlavorSlide1Description;

  /// No description provided for @introFlavorSlide2Title.
  ///
  /// In pt, this message translates to:
  /// **'Praticidade no dia a dia'**
  String get introFlavorSlide2Title;

  /// No description provided for @introFlavorSlide2YellowTitle.
  ///
  /// In pt, this message translates to:
  /// **'Praticidade'**
  String get introFlavorSlide2YellowTitle;

  /// No description provided for @introFlavorSlide2WhiteTitle.
  ///
  /// In pt, this message translates to:
  /// **'no dia a dia'**
  String get introFlavorSlide2WhiteTitle;

  /// No description provided for @introFlavorSlide2Description.
  ///
  /// In pt, this message translates to:
  /// **'Tenha acesso a todas as informações do seu veículo através de um único app.'**
  String get introFlavorSlide2Description;

  /// No description provided for @introFlavorSlide2Warning.
  ///
  /// In pt, this message translates to:
  /// **'E muito mais!'**
  String get introFlavorSlide2Warning;

  /// No description provided for @introFlavorSlide2Item1.
  ///
  /// In pt, this message translates to:
  /// **'Alertas de manutenção preventiva'**
  String get introFlavorSlide2Item1;

  /// No description provided for @introFlavorSlide2Item2.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de serviços e garantia'**
  String get introFlavorSlide2Item2;

  /// No description provided for @introFlavorSlide2Item3.
  ///
  /// In pt, this message translates to:
  /// **'Acesso ao seguro e suas coberturas'**
  String get introFlavorSlide2Item3;

  /// No description provided for @introFlavorSlide3Description.
  ///
  /// In pt, this message translates to:
  /// **'Explore ofertas e integrações exclusivas, como seguros, clube de vantagens e serviços adicionais.'**
  String get introFlavorSlide3Description;

  /// No description provided for @introFlavorSlide3YellowTitle.
  ///
  /// In pt, this message translates to:
  /// **'Benefícios'**
  String get introFlavorSlide3YellowTitle;

  /// No description provided for @introFlavorSlide3WhiteTitle.
  ///
  /// In pt, this message translates to:
  /// **'exclusivos pra você'**
  String get introFlavorSlide3WhiteTitle;

  /// No description provided for @introFlavorSlide4Title.
  ///
  /// In pt, this message translates to:
  /// **'Vamos começar?'**
  String get introFlavorSlide4Title;

  /// No description provided for @introFlavorSlide4Description.
  ///
  /// In pt, this message translates to:
  /// **'Faça login ou crie sua conta para acessar todas as funcionalidades.'**
  String get introFlavorSlide4Description;

  /// No description provided for @introFlavorSlide4YellowTitle.
  ///
  /// In pt, this message translates to:
  /// **'Vamos começar?'**
  String get introFlavorSlide4YellowTitle;

  /// No description provided for @introFlavorSlide4WhiteTitle.
  ///
  /// In pt, this message translates to:
  /// **'É rápido e fácil'**
  String get introFlavorSlide4WhiteTitle;

  /// No description provided for @home.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get home;

  /// No description provided for @homeServices.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get homeServices;

  /// No description provided for @homeStores.
  ///
  /// In pt, this message translates to:
  /// **'Lojas'**
  String get homeStores;

  /// No description provided for @homeSupport.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento'**
  String get homeSupport;

  /// No description provided for @homeServicesSchedule.
  ///
  /// In pt, this message translates to:
  /// **'Agendar\nserviço'**
  String get homeServicesSchedule;

  /// No description provided for @homeServicesHistory.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de serviços'**
  String get homeServicesHistory;

  /// No description provided for @homeServicesInsurance.
  ///
  /// In pt, this message translates to:
  /// **'Meus\nProdutos'**
  String get homeServicesInsurance;

  /// No description provided for @homeServicesTracking.
  ///
  /// In pt, this message translates to:
  /// **'Rastreamento'**
  String get homeServicesTracking;

  /// No description provided for @homeServicesContract.
  ///
  /// In pt, this message translates to:
  /// **'Contrato'**
  String get homeServicesContract;

  /// No description provided for @homeVehicleModels.
  ///
  /// In pt, this message translates to:
  /// **'Modelo de veículos'**
  String get homeVehicleModels;

  /// No description provided for @homeAssistance24h.
  ///
  /// In pt, this message translates to:
  /// **'Assistência 24h'**
  String get homeAssistance24h;

  /// No description provided for @homeVehicleHeaderButton.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar veículo'**
  String get homeVehicleHeaderButton;

  /// No description provided for @homeVehicleHeaderDeleteButton.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get homeVehicleHeaderDeleteButton;

  /// No description provided for @homeVehicleHeaderEditButton.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get homeVehicleHeaderEditButton;

  /// No description provided for @homeVehicleHeaderDropDownButton.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar veículos'**
  String get homeVehicleHeaderDropDownButton;

  /// No description provided for @vehicleSummaryButtonSafeZone.
  ///
  /// In pt, this message translates to:
  /// **'Zona segura'**
  String get vehicleSummaryButtonSafeZone;

  /// No description provided for @vehicleSummarySafeZoneEnabled.
  ///
  /// In pt, this message translates to:
  /// **'Zona segura ativada'**
  String get vehicleSummarySafeZoneEnabled;

  /// No description provided for @vehicleSummaryButtonHistory.
  ///
  /// In pt, this message translates to:
  /// **'Ver histórico'**
  String get vehicleSummaryButtonHistory;

  /// No description provided for @vehicleSummaryUnitKm.
  ///
  /// In pt, this message translates to:
  /// **'km'**
  String get vehicleSummaryUnitKm;

  /// No description provided for @vehicleSummaryUnitKmh.
  ///
  /// In pt, this message translates to:
  /// **'km/h'**
  String get vehicleSummaryUnitKmh;

  /// No description provided for @safeZoneTitle.
  ///
  /// In pt, this message translates to:
  /// **'Zona segura'**
  String get safeZoneTitle;

  /// No description provided for @safeZoneAddress.
  ///
  /// In pt, this message translates to:
  /// **'Você está no endereço: {address}'**
  String safeZoneAddress(String address);

  /// No description provided for @safeZoneRadiusLabel.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o raio de segurança:'**
  String get safeZoneRadiusLabel;

  /// No description provided for @safeZoneMinimum.
  ///
  /// In pt, this message translates to:
  /// **'Mínimo'**
  String get safeZoneMinimum;

  /// No description provided for @safeZoneMaximum.
  ///
  /// In pt, this message translates to:
  /// **'Máximo'**
  String get safeZoneMaximum;

  /// No description provided for @safeZoneMeters.
  ///
  /// In pt, this message translates to:
  /// **'{meters} m'**
  String safeZoneMeters(int meters);

  /// No description provided for @safeZoneNotificationDescription.
  ///
  /// In pt, this message translates to:
  /// **'Você receberá notificações quando seu veículo estiver fora da área definida.'**
  String get safeZoneNotificationDescription;

  /// No description provided for @safeZoneActivate.
  ///
  /// In pt, this message translates to:
  /// **'Ativar'**
  String get safeZoneActivate;

  /// No description provided for @safeZoneActivating.
  ///
  /// In pt, this message translates to:
  /// **'Ativando'**
  String get safeZoneActivating;

  /// No description provided for @safeZoneDeactivateTitle.
  ///
  /// In pt, this message translates to:
  /// **'Desativar Zona Segura'**
  String get safeZoneDeactivateTitle;

  /// No description provided for @safeZoneDeactivateDescription.
  ///
  /// In pt, this message translates to:
  /// **'As notificações de monitoramento serão interrompidas até que uma nova zona seja configurada.'**
  String get safeZoneDeactivateDescription;

  /// No description provided for @safeZoneDeactivate.
  ///
  /// In pt, this message translates to:
  /// **'Desativar'**
  String get safeZoneDeactivate;

  /// No description provided for @safeZoneDeactivating.
  ///
  /// In pt, this message translates to:
  /// **'Desativando'**
  String get safeZoneDeactivating;

  /// No description provided for @safeZoneCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get safeZoneCancel;

  /// No description provided for @safeZoneActionError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar a zona segura. Tente novamente.'**
  String get safeZoneActionError;

  /// No description provided for @trackingRetryButton.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get trackingRetryButton;

  /// No description provided for @trackingEmptyMessage.
  ///
  /// In pt, this message translates to:
  /// **'Sem dados'**
  String get trackingEmptyMessage;

  /// No description provided for @trackingAddressCopied.
  ///
  /// In pt, this message translates to:
  /// **'Endereço copiado com sucesso.'**
  String get trackingAddressCopied;

  /// No description provided for @trackingContactWhatsAppMotochefe.
  ///
  /// In pt, this message translates to:
  /// **'whatsapp Motochefe'**
  String get trackingContactWhatsAppMotochefe;

  /// No description provided for @trackingContactCallMotochefe.
  ///
  /// In pt, this message translates to:
  /// **'Ligar Motochefe'**
  String get trackingContactCallMotochefe;

  /// No description provided for @trackingContactCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get trackingContactCancel;

  /// No description provided for @trackingTitle.
  ///
  /// In pt, this message translates to:
  /// **'RASTREAMENTO'**
  String get trackingTitle;

  /// No description provided for @trackingHistoryTitle.
  ///
  /// In pt, this message translates to:
  /// **'HISTÓRICO'**
  String get trackingHistoryTitle;

  /// No description provided for @trackingHistoryVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Nome do veículo'**
  String get trackingHistoryVehicle;

  /// No description provided for @trackingHistoryToday.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get trackingHistoryToday;

  /// No description provided for @trackingHistoryLastThreeDays.
  ///
  /// In pt, this message translates to:
  /// **'Últimos 3 dias'**
  String get trackingHistoryLastThreeDays;

  /// No description provided for @trackingHistoryPreviousWeek.
  ///
  /// In pt, this message translates to:
  /// **'Semana passada'**
  String get trackingHistoryPreviousWeek;

  /// No description provided for @trackingHistoryPreviousMonth.
  ///
  /// In pt, this message translates to:
  /// **'Último mês'**
  String get trackingHistoryPreviousMonth;

  /// No description provided for @trackingHistorySelectDate.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar data específica'**
  String get trackingHistorySelectDate;

  /// No description provided for @trackingHistoryApply.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar'**
  String get trackingHistoryApply;

  /// No description provided for @trackingHistoryCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get trackingHistoryCancel;

  /// No description provided for @trackingHistoryEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Sem dados'**
  String get trackingHistoryEmpty;

  /// No description provided for @trackingHistoryEmptyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sem posições neste período'**
  String get trackingHistoryEmptyTitle;

  /// No description provided for @trackingHistoryEmptyDescription.
  ///
  /// In pt, this message translates to:
  /// **'Não há registros deste veículo entre {start} e {end}. Ele pode ter ficado parado ou desligado no intervalo.'**
  String trackingHistoryEmptyDescription(String start, String end);

  /// No description provided for @trackingHistoryErrorTitle.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar'**
  String get trackingHistoryErrorTitle;

  /// No description provided for @trackingHistoryErrorDescription.
  ///
  /// In pt, this message translates to:
  /// **'Verifique sua conexão e tente novamente.'**
  String get trackingHistoryErrorDescription;

  /// No description provided for @trackingHistoryAddressLoading.
  ///
  /// In pt, this message translates to:
  /// **'Carregando...'**
  String get trackingHistoryAddressLoading;

  /// No description provided for @trackingHistorySpeed.
  ///
  /// In pt, this message translates to:
  /// **'{speed} km/h'**
  String trackingHistorySpeed(int speed);

  /// No description provided for @trackingHistoryDateRange.
  ///
  /// In pt, this message translates to:
  /// **'{start} - {end}'**
  String trackingHistoryDateRange(String start, String end);

  /// No description provided for @homeVehicleHeaderEmptyMessage.
  ///
  /// In pt, this message translates to:
  /// **'Adicione seu(s) veículo(s) para ter uma experiência completa e personalizada.'**
  String get homeVehicleHeaderEmptyMessage;

  /// No description provided for @homeVehicleHeaderNoVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum veículo cadastrado'**
  String get homeVehicleHeaderNoVehicle;

  /// No description provided for @myVehiclesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Meus veículos'**
  String get myVehiclesTitle;

  /// No description provided for @myVehiclesSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um veículo para acessar os dados e funcionalidades vinculados a ele.'**
  String get myVehiclesSubtitle;

  /// No description provided for @myVehiclesChangeButton.
  ///
  /// In pt, this message translates to:
  /// **'Trocar veículo'**
  String get myVehiclesChangeButton;

  /// No description provided for @myVehiclesAddVehicleButton.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar novo veículo'**
  String get myVehiclesAddVehicleButton;

  /// No description provided for @homeNoVehicleForContracts.
  ///
  /// In pt, this message translates to:
  /// **'Adicione um veículo para acessar os contratos.'**
  String get homeNoVehicleForContracts;

  /// No description provided for @homeVehicleHeaderNextReviewMessage.
  ///
  /// In pt, this message translates to:
  /// **'Agende a sua próxima revisão até o dia {date}'**
  String homeVehicleHeaderNextReviewMessage(String date);

  /// No description provided for @vehicleDeleteDialogDescription.
  ///
  /// In pt, this message translates to:
  /// **'Você está prestes a excluir o veículo “{vehicleName}”.\nEssa ação também irá remover todos os contratos associados a ele e não poderá ser desfeita.'**
  String vehicleDeleteDialogDescription(String vehicleName);

  /// No description provided for @vehicleDeleteDialogDeleteButton.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get vehicleDeleteDialogDeleteButton;

  /// No description provided for @vehicleDeleteDialogCancelButton.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get vehicleDeleteDialogCancelButton;

  /// No description provided for @drawerHome.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get drawerHome;

  /// No description provided for @drawerBenefits.
  ///
  /// In pt, this message translates to:
  /// **'Benefícios'**
  String get drawerBenefits;

  /// No description provided for @drawerAridePark.
  ///
  /// In pt, this message translates to:
  /// **'Aride Park'**
  String get drawerAridePark;

  /// No description provided for @drawerModels.
  ///
  /// In pt, this message translates to:
  /// **'Modelos'**
  String get drawerModels;

  /// No description provided for @drawerStores.
  ///
  /// In pt, this message translates to:
  /// **'Lojas'**
  String get drawerStores;

  /// No description provided for @drawerMyVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Meu veículo'**
  String get drawerMyVehicle;

  /// No description provided for @drawerMyContracts.
  ///
  /// In pt, this message translates to:
  /// **'Meus contratos'**
  String get drawerMyContracts;

  /// No description provided for @drawerRegisterVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Registrar veículo'**
  String get drawerRegisterVehicle;

  /// No description provided for @drawerScheduleService.
  ///
  /// In pt, this message translates to:
  /// **'Agendar serviço'**
  String get drawerScheduleService;

  /// No description provided for @drawerSupport.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento'**
  String get drawerSupport;

  /// No description provided for @drawerMyProfile.
  ///
  /// In pt, this message translates to:
  /// **'Meu perfil'**
  String get drawerMyProfile;

  /// No description provided for @drawerLoginToSeeContracts.
  ///
  /// In pt, this message translates to:
  /// **'Faça login para ver seus contratos e gerenciar veículos.'**
  String get drawerLoginToSeeContracts;

  /// No description provided for @drawerLogoutFromApp.
  ///
  /// In pt, this message translates to:
  /// **'Sair do app'**
  String get drawerLogoutFromApp;

  /// No description provided for @drawerHelloVisitor.
  ///
  /// In pt, this message translates to:
  /// **'Olá, Visitante!'**
  String get drawerHelloVisitor;

  /// No description provided for @drawerHelloClient.
  ///
  /// In pt, this message translates to:
  /// **'Olá, Cliente!'**
  String get drawerHelloClient;

  /// No description provided for @drawerClient.
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get drawerClient;

  /// No description provided for @drawerErrorLogout.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao sair. Tente novamente.'**
  String get drawerErrorLogout;

  /// No description provided for @drawerButtonEnterOrRegister.
  ///
  /// In pt, this message translates to:
  /// **'Entrar ou cadastrar'**
  String get drawerButtonEnterOrRegister;

  /// No description provided for @storePageFindAStore.
  ///
  /// In pt, this message translates to:
  /// **'Encontre uma loja'**
  String get storePageFindAStore;

  /// No description provided for @storePageNoStoreRegistred.
  ///
  /// In pt, this message translates to:
  /// **'Estamos realizando uma atualização no sistema. Em breve, todas as lojas estarão disponíveis novamente.'**
  String get storePageNoStoreRegistred;

  /// No description provided for @storeCardTraceRoute.
  ///
  /// In pt, this message translates to:
  /// **'Traçar rota'**
  String get storeCardTraceRoute;

  /// No description provided for @storeCardOpenMap.
  ///
  /// In pt, this message translates to:
  /// **'Ver no mapa'**
  String get storeCardOpenMap;

  /// No description provided for @storeWhatsAppMessage.
  ///
  /// In pt, this message translates to:
  /// **'Olá! 😊 Aqui é o atendimento da {appName}. Me conta, como posso te ajudar hoje?'**
  String storeWhatsAppMessage(String appName);

  /// No description provided for @navigationDialogChooseApp.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o app de navegação para iniciar sua rota.'**
  String get navigationDialogChooseApp;

  /// No description provided for @navigationDialogOpenGoogleMaps.
  ///
  /// In pt, this message translates to:
  /// **'Abrir no Google Maps'**
  String get navigationDialogOpenGoogleMaps;

  /// No description provided for @navigationDialogOpenWaze.
  ///
  /// In pt, this message translates to:
  /// **'Abrir no Waze'**
  String get navigationDialogOpenWaze;

  /// No description provided for @navigationDialogOpenAppleMaps.
  ///
  /// In pt, this message translates to:
  /// **'Maps'**
  String get navigationDialogOpenAppleMaps;

  /// No description provided for @searchBarCityDistrictPostalCode.
  ///
  /// In pt, this message translates to:
  /// **'Cidade, bairro ou CEP'**
  String get searchBarCityDistrictPostalCode;

  /// No description provided for @supportDescription.
  ///
  /// In pt, this message translates to:
  /// **'Nossa equipe está pronta para fornecer suporte e orientação sempre que você precisar.'**
  String get supportDescription;

  /// No description provided for @falaMotochefePrefix.
  ///
  /// In pt, this message translates to:
  /// **'Seu '**
  String get falaMotochefePrefix;

  /// No description provided for @falaMotochefeDirectChannel.
  ///
  /// In pt, this message translates to:
  /// **'canal direto'**
  String get falaMotochefeDirectChannel;

  /// No description provided for @falaMotochefeMiddle.
  ///
  /// In pt, this message translates to:
  /// **' com a '**
  String get falaMotochefeMiddle;

  /// No description provided for @falaMotochefeBrand.
  ///
  /// In pt, this message translates to:
  /// **'MotoChefe'**
  String get falaMotochefeBrand;

  /// No description provided for @falaMotochefeSuffix.
  ///
  /// In pt, this message translates to:
  /// **' pelo '**
  String get falaMotochefeSuffix;

  /// No description provided for @falaMotochefeApp.
  ///
  /// In pt, this message translates to:
  /// **'app.'**
  String get falaMotochefeApp;

  /// No description provided for @falaMotochefeCta.
  ///
  /// In pt, this message translates to:
  /// **'Entrar em contato agora'**
  String get falaMotochefeCta;

  /// No description provided for @falaMotochefeTopicService.
  ///
  /// In pt, this message translates to:
  /// **'ATENDIMENTO'**
  String get falaMotochefeTopicService;

  /// No description provided for @falaMotochefeTopicSuggestions.
  ///
  /// In pt, this message translates to:
  /// **'SUGESTÕES'**
  String get falaMotochefeTopicSuggestions;

  /// No description provided for @falaMotochefeTopicComplaints.
  ///
  /// In pt, this message translates to:
  /// **'RECLAMAÇÕES'**
  String get falaMotochefeTopicComplaints;

  /// No description provided for @falaMotochefeTopicPraise.
  ///
  /// In pt, this message translates to:
  /// **'ELOGIOS'**
  String get falaMotochefeTopicPraise;

  /// No description provided for @supportWhatsAppMessage.
  ///
  /// In pt, this message translates to:
  /// **'Olá! 👋 Estou entrando em contato pelo app {appName}. Preciso de ajuda com um atendimento.'**
  String supportWhatsAppMessage(String appName);

  /// No description provided for @supportEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum contato cadastrado.'**
  String get supportEmpty;

  /// No description provided for @errorSessionExpired.
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada.'**
  String get errorSessionExpired;

  /// No description provided for @errorUnexpected.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado. Tente novamente.'**
  String get errorUnexpected;

  /// No description provided for @arideParkDescription.
  ///
  /// In pt, this message translates to:
  /// **'Aride Park é um benefício exclusivo para assinantes do Clube Motochefe que oferece o primeiro período totalmente gratuito em todas as unidades Safety Park.'**
  String get arideParkDescription;

  /// No description provided for @safetyMessage.
  ///
  /// In pt, this message translates to:
  /// **'Segurança sempre perto de você'**
  String get safetyMessage;

  /// No description provided for @exclusivePartnership.
  ///
  /// In pt, this message translates to:
  /// **'Parceria exclusiva com a rede Safety Park.'**
  String get exclusivePartnership;

  /// No description provided for @howToUseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Como usar a Aride Park'**
  String get howToUseTitle;

  /// No description provided for @howToUseStep1.
  ///
  /// In pt, this message translates to:
  /// **'Chegue na Safety Park'**
  String get howToUseStep1;

  /// No description provided for @howToUseStep2.
  ///
  /// In pt, this message translates to:
  /// **'Diga que é do Clube MotoChefe'**
  String get howToUseStep2;

  /// No description provided for @howToUseStep3.
  ///
  /// In pt, this message translates to:
  /// **'Informe sua Placa Virtual'**
  String get howToUseStep3;

  /// No description provided for @howToUseStep4.
  ///
  /// In pt, this message translates to:
  /// **'Estacione nos locais indicados'**
  String get howToUseStep4;

  /// No description provided for @howToUseStep5.
  ///
  /// In pt, this message translates to:
  /// **'Tranque o veículo com cadeado'**
  String get howToUseStep5;

  /// No description provided for @howToUseStep6.
  ///
  /// In pt, this message translates to:
  /// **'Aproveite o seu benefício.'**
  String get howToUseStep6;

  /// No description provided for @joinClubMessage.
  ///
  /// In pt, this message translates to:
  /// **'Associe-se ao nosso clube e aproveite esse e muitos outros benefícios que preparamos pra você.'**
  String get joinClubMessage;

  /// No description provided for @notClientQuestion.
  ///
  /// In pt, this message translates to:
  /// **'Ainda não é cliente?'**
  String get notClientQuestion;

  /// No description provided for @clickHere.
  ///
  /// In pt, this message translates to:
  /// **'Clique aqui'**
  String get clickHere;

  /// No description provided for @termsDisclaimer.
  ///
  /// In pt, this message translates to:
  /// **'A Safety Park disponibiliza as vagas conforme as condições informadas. A Aride oferece o benefício, sem responsabilidade por danos ou furtos fora do termo. Ao utilizar, você concorda com as condições do benefício.'**
  String get termsDisclaimer;

  /// No description provided for @seeNearbyUnits.
  ///
  /// In pt, this message translates to:
  /// **'Ver unidades próximas'**
  String get seeNearbyUnits;

  /// No description provided for @seeVirtualPlate.
  ///
  /// In pt, this message translates to:
  /// **'Ver minha placa virtual'**
  String get seeVirtualPlate;

  /// No description provided for @seeMore.
  ///
  /// In pt, this message translates to:
  /// **'Ver mais'**
  String get seeMore;

  /// No description provided for @seeLess.
  ///
  /// In pt, this message translates to:
  /// **'Ver menos'**
  String get seeLess;

  /// No description provided for @useVirtualPlate.
  ///
  /// In pt, this message translates to:
  /// **'Use sua placa virtual para utilizar o benefício Aride Park.'**
  String get useVirtualPlate;

  /// No description provided for @virtualPlate.
  ///
  /// In pt, this message translates to:
  /// **'Placa virtual'**
  String get virtualPlate;

  /// No description provided for @virtualPlateInfo.
  ///
  /// In pt, this message translates to:
  /// **'A Placa Virtual é usada para que o seu equipamento seja habilitado a usar o Aride Park nos estacionamentos do Safety Park. Informe na entrada e aproveite o benefício exclusivo.'**
  String get virtualPlateInfo;

  /// No description provided for @nearbySafetyUnits.
  ///
  /// In pt, this message translates to:
  /// **'Unidades próximas Safety Park'**
  String get nearbySafetyUnits;

  /// No description provided for @noActiveContractMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não possui um contrato ativo? Conheça nossos serviços e aproveite o benefício da Aride Park e muito mais.'**
  String get noActiveContractMessage;

  /// No description provided for @becomeClient.
  ///
  /// In pt, this message translates to:
  /// **'Quero ser cliente'**
  String get becomeClient;

  /// No description provided for @notificationsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Notificações'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não possui notificações. Continue explorando o app e conheça nossos produtos e benefícios!'**
  String get notificationsEmpty;

  /// No description provided for @notificationsDescriptionActive.
  ///
  /// In pt, this message translates to:
  /// **'Ative as notificações para receber atualizações importantes sobre seus pedidos, status, alertas de segurança e novidades.'**
  String get notificationsDescriptionActive;

  /// No description provided for @notificationsActive.
  ///
  /// In pt, this message translates to:
  /// **'Ativar'**
  String get notificationsActive;

  /// No description provided for @notificationsNotNow.
  ///
  /// In pt, this message translates to:
  /// **'Agora não'**
  String get notificationsNotNow;

  /// No description provided for @selectVehicleToViewContracts.
  ///
  /// In pt, this message translates to:
  /// **'Selecione um veículo para visualizar os contratos vinculados a ele.'**
  String get selectVehicleToViewContracts;

  /// No description provided for @associateVehicleToClub.
  ///
  /// In pt, this message translates to:
  /// **'Associe seu veículo ao nosso clube e aproveite os benefícios da Aride Park e muito mais.'**
  String get associateVehicleToClub;

  /// No description provided for @yourVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Seu veículo'**
  String get yourVehicle;

  /// No description provided for @noVirtualPlate.
  ///
  /// In pt, this message translates to:
  /// **'ainda não possui uma placa virtual.'**
  String get noVirtualPlate;

  /// No description provided for @wantVirtualPlate.
  ///
  /// In pt, this message translates to:
  /// **'Quero ter uma placa virtual'**
  String get wantVirtualPlate;

  /// No description provided for @knowAridePark.
  ///
  /// In pt, this message translates to:
  /// **'Conheça a Aride Park'**
  String get knowAridePark;

  /// No description provided for @vehicleModel.
  ///
  /// In pt, this message translates to:
  /// **'Modelo'**
  String get vehicleModel;

  /// No description provided for @chassis.
  ///
  /// In pt, this message translates to:
  /// **'Chassi'**
  String get chassis;

  /// No description provided for @color.
  ///
  /// In pt, this message translates to:
  /// **'Cor'**
  String get color;

  /// No description provided for @warranty.
  ///
  /// In pt, this message translates to:
  /// **'Garantia'**
  String get warranty;

  /// No description provided for @nextService.
  ///
  /// In pt, this message translates to:
  /// **'Próxima revisão'**
  String get nextService;

  /// No description provided for @noActiveContract.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não tem um contrato ativo. Conheça nossos serviços e aproveite nossos benefícios.'**
  String get noActiveContract;

  /// No description provided for @contractDetails.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do contrato'**
  String get contractDetails;

  /// No description provided for @name.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get name;

  /// No description provided for @phone.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get phone;

  /// No description provided for @cpf.
  ///
  /// In pt, this message translates to:
  /// **'CPF'**
  String get cpf;

  /// No description provided for @gender.
  ///
  /// In pt, this message translates to:
  /// **'Gênero'**
  String get gender;

  /// No description provided for @lastName.
  ///
  /// In pt, this message translates to:
  /// **'Sobrenome'**
  String get lastName;

  /// No description provided for @birthDate.
  ///
  /// In pt, this message translates to:
  /// **'Data de nascimento'**
  String get birthDate;

  /// No description provided for @register.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar'**
  String get register;

  /// No description provided for @genderMale.
  ///
  /// In pt, this message translates to:
  /// **'Masculino'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In pt, this message translates to:
  /// **'Feminino'**
  String get genderFemale;

  /// No description provided for @enable.
  ///
  /// In pt, this message translates to:
  /// **'Ativo'**
  String get enable;

  /// No description provided for @disabled.
  ///
  /// In pt, this message translates to:
  /// **'Desativado'**
  String get disabled;

  /// No description provided for @contracts.
  ///
  /// In pt, this message translates to:
  /// **'Contratos'**
  String get contracts;

  /// No description provided for @contract.
  ///
  /// In pt, this message translates to:
  /// **'Contrato'**
  String get contract;

  /// No description provided for @contractButtonViewDetails.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes'**
  String get contractButtonViewDetails;

  /// No description provided for @contractLabeluntil.
  ///
  /// In pt, this message translates to:
  /// **'até'**
  String get contractLabeluntil;

  /// No description provided for @contractButtonTextUnderstood.
  ///
  /// In pt, this message translates to:
  /// **'Ok, entendi'**
  String get contractButtonTextUnderstood;

  /// No description provided for @contractItemPayments.
  ///
  /// In pt, this message translates to:
  /// **'Pagamentos'**
  String get contractItemPayments;

  /// No description provided for @contractItemCoverages.
  ///
  /// In pt, this message translates to:
  /// **'Coberturas'**
  String get contractItemCoverages;

  /// No description provided for @contractItemEmergencyContact.
  ///
  /// In pt, this message translates to:
  /// **'Contato de emergência'**
  String get contractItemEmergencyContact;

  /// No description provided for @contractLabelValidity.
  ///
  /// In pt, this message translates to:
  /// **'Vigência'**
  String get contractLabelValidity;

  /// No description provided for @contractLabelVehicleName.
  ///
  /// In pt, this message translates to:
  /// **'Nome do veículo'**
  String get contractLabelVehicleName;

  /// No description provided for @contractLabelnoItems.
  ///
  /// In pt, this message translates to:
  /// **'Não possui'**
  String get contractLabelnoItems;

  /// No description provided for @contractLabelnoName.
  ///
  /// In pt, this message translates to:
  /// **'Sem nome'**
  String get contractLabelnoName;

  /// No description provided for @registerVehicleTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar veículo'**
  String get registerVehicleTitle;

  /// No description provided for @registerVehicleDescription.
  ///
  /// In pt, this message translates to:
  /// **'Cadastre seu veículo para ter uma experiência\ncompleta e personalizada.'**
  String get registerVehicleDescription;

  /// No description provided for @registerVehicleInputType.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get registerVehicleInputType;

  /// No description provided for @registerVehicleInputModel.
  ///
  /// In pt, this message translates to:
  /// **'Modelo'**
  String get registerVehicleInputModel;

  /// No description provided for @registerVehicleInputColor.
  ///
  /// In pt, this message translates to:
  /// **'Cor'**
  String get registerVehicleInputColor;

  /// No description provided for @registerVehicleInputSerialNumber.
  ///
  /// In pt, this message translates to:
  /// **'Número de série'**
  String get registerVehicleInputSerialNumber;

  /// No description provided for @registerVehicleInputChassi.
  ///
  /// In pt, this message translates to:
  /// **'Chassi'**
  String get registerVehicleInputChassi;

  /// No description provided for @registerVehicleInputYearOfManufacture.
  ///
  /// In pt, this message translates to:
  /// **'Ano de fabricação'**
  String get registerVehicleInputYearOfManufacture;

  /// No description provided for @registerVehicleInputValue.
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get registerVehicleInputValue;

  /// No description provided for @registerVehicleInputBatteryModel.
  ///
  /// In pt, this message translates to:
  /// **'Modelo da bateria'**
  String get registerVehicleInputBatteryModel;

  /// No description provided for @registerVehicleInputBatterySerialNumber.
  ///
  /// In pt, this message translates to:
  /// **'Número de série da bateria'**
  String get registerVehicleInputBatterySerialNumber;

  /// No description provided for @registerVehicleInputName.
  ///
  /// In pt, this message translates to:
  /// **'Dê um nome para o seu veículo'**
  String get registerVehicleInputName;

  /// No description provided for @registerVehicleHintName.
  ///
  /// In pt, this message translates to:
  /// **'Nome do veículo'**
  String get registerVehicleHintName;

  /// No description provided for @registerVehicleHintValue.
  ///
  /// In pt, this message translates to:
  /// **'R\$'**
  String get registerVehicleHintValue;

  /// No description provided for @registerVehicleTypeBicycle.
  ///
  /// In pt, this message translates to:
  /// **'Bicicleta'**
  String get registerVehicleTypeBicycle;

  /// No description provided for @registerVehicleTypeEBike.
  ///
  /// In pt, this message translates to:
  /// **'E-bike'**
  String get registerVehicleTypeEBike;

  /// No description provided for @registerVehicleTypeSelfPropelled.
  ///
  /// In pt, this message translates to:
  /// **'Autopropelido'**
  String get registerVehicleTypeSelfPropelled;

  /// No description provided for @registerVehicleTypeMoped.
  ///
  /// In pt, this message translates to:
  /// **'Ciclomotor'**
  String get registerVehicleTypeMoped;

  /// No description provided for @registerVehicleValidatorEmptyType.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, escolha o tipo'**
  String get registerVehicleValidatorEmptyType;

  /// No description provided for @registerVehicleValidatorEmptyModel.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, escolha o modelo'**
  String get registerVehicleValidatorEmptyModel;

  /// No description provided for @registerVehicleValidatorEmptyColor.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, escolha a cor'**
  String get registerVehicleValidatorEmptyColor;

  /// No description provided for @registerVehicleValidatorEmptyYearOfManufacture.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, escolha o ano de fabricação'**
  String get registerVehicleValidatorEmptyYearOfManufacture;

  /// No description provided for @registerVehicleValidatorEmptySerialNumber.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o número de série'**
  String get registerVehicleValidatorEmptySerialNumber;

  /// No description provided for @registerVehicleValidatorEmptyChassi.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o chassi'**
  String get registerVehicleValidatorEmptyChassi;

  /// No description provided for @registerVehicleValidatorEmptyBatteryModel.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o modelo da bateria'**
  String get registerVehicleValidatorEmptyBatteryModel;

  /// No description provided for @registerVehicleValidatorEmptyBatterySerialNumber.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o nNúmero de série da bateria'**
  String get registerVehicleValidatorEmptyBatterySerialNumber;

  /// No description provided for @registerVehicleValidatorEmptyName.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o nome'**
  String get registerVehicleValidatorEmptyName;

  /// No description provided for @registerVehicleValidatorEmptyValue.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o valor'**
  String get registerVehicleValidatorEmptyValue;

  /// No description provided for @registerVehicleButtonNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get registerVehicleButtonNext;

  /// No description provided for @registerVehicleButtonRegister.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar'**
  String get registerVehicleButtonRegister;

  /// No description provided for @registerVehicleToastSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Veículo cadastrado com sucesso'**
  String get registerVehicleToastSuccess;

  /// No description provided for @registerVehicleToastCameraPermissionDenied.
  ///
  /// In pt, this message translates to:
  /// **'Permissão de câmera negada. Habilite nas configurações do dispositivo.'**
  String get registerVehicleToastCameraPermissionDenied;

  /// No description provided for @registerVehicleToastInvoiceOcrFailed.
  ///
  /// In pt, this message translates to:
  /// **'Não conseguimos ler sua nota. Preencha os dados manualmente.'**
  String get registerVehicleToastInvoiceOcrFailed;

  /// No description provided for @registerVehicleToastConvertError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível cadastrar o veículo com os dados informados'**
  String get registerVehicleToastConvertError;

  /// No description provided for @registerVehicleTermsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Antes de seguir, pedimos que você leia e aceite os termos'**
  String get registerVehicleTermsTitle;

  /// No description provided for @registerVehicleAcceptTermsLink.
  ///
  /// In pt, this message translates to:
  /// **'Antes de seguir, pedimos que você leia e aceite o '**
  String get registerVehicleAcceptTermsLink;

  /// No description provided for @registerVehicleTermsDescription.
  ///
  /// In pt, this message translates to:
  /// **'Para continuar, é necessário aceitar os termos obrigatórios abaixo'**
  String get registerVehicleTermsDescription;

  /// No description provided for @registerVehicleTermsViewTerm.
  ///
  /// In pt, this message translates to:
  /// **'Ver termo'**
  String get registerVehicleTermsViewTerm;

  /// No description provided for @registerVehicleTermsMandatory.
  ///
  /// In pt, this message translates to:
  /// **'OBRIGATÓRIO'**
  String get registerVehicleTermsMandatory;

  /// No description provided for @registerVehicleTermsLoadError.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro ao carregar os termos.'**
  String get registerVehicleTermsLoadError;

  /// No description provided for @registerVehicleValidatorMandatoryTerms.
  ///
  /// In pt, this message translates to:
  /// **'Aceite todos os termos obrigatórios para continuar'**
  String get registerVehicleValidatorMandatoryTerms;

  /// No description provided for @registerVehicleTermDetailsButtonAccept.
  ///
  /// In pt, this message translates to:
  /// **'ACEITAR'**
  String get registerVehicleTermDetailsButtonAccept;

  /// No description provided for @termsOfUseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Termos de uso'**
  String get termsOfUseTitle;

  /// No description provided for @termsOfUseDescription.
  ///
  /// In pt, this message translates to:
  /// **'Antes de seguir, pedimos que você leia e aceite nosso Termos de Uso.'**
  String get termsOfUseDescription;

  /// No description provided for @termsOfUseButtonAccept.
  ///
  /// In pt, this message translates to:
  /// **'Aceitar e continuar'**
  String get termsOfUseButtonAccept;

  /// No description provided for @termsError.
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro ao carregar os termos.'**
  String get termsError;

  /// No description provided for @updateVehicleTitle.
  ///
  /// In pt, this message translates to:
  /// **'Editar dados do veículo'**
  String get updateVehicleTitle;

  /// No description provided for @updateVehicleDescription.
  ///
  /// In pt, this message translates to:
  /// **'Confirme os dados do seu veículo'**
  String get updateVehicleDescription;

  /// No description provided for @updateVehicleButtonUpdate.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar dados do veículo'**
  String get updateVehicleButtonUpdate;

  /// No description provided for @updateVehicleToastSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Veículo atualizado com sucesso'**
  String get updateVehicleToastSuccess;

  /// No description provided for @updateVehicleToastConvertError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar o veículo com os dados informados'**
  String get updateVehicleToastConvertError;

  /// No description provided for @coverageVehicleNameLabel.
  ///
  /// In pt, this message translates to:
  /// **'Nome do veículo'**
  String get coverageVehicleNameLabel;

  /// No description provided for @coverageVehicleModelLabel.
  ///
  /// In pt, this message translates to:
  /// **'Modelo'**
  String get coverageVehicleModelLabel;

  /// No description provided for @coverageVehicleChassisLabel.
  ///
  /// In pt, this message translates to:
  /// **'Chassi'**
  String get coverageVehicleChassisLabel;

  /// No description provided for @coverageVehicleColorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cor'**
  String get coverageVehicleColorLabel;

  /// No description provided for @coverageVehicleWarrantyLabel.
  ///
  /// In pt, this message translates to:
  /// **'Garantia'**
  String get coverageVehicleWarrantyLabel;

  /// No description provided for @coverageContractLabel.
  ///
  /// In pt, this message translates to:
  /// **'Contrato: {contract}'**
  String coverageContractLabel(String contract);

  /// No description provided for @coverageContractStatusActive.
  ///
  /// In pt, this message translates to:
  /// **'ATIVO'**
  String get coverageContractStatusActive;

  /// No description provided for @coverageContractStatusInactive.
  ///
  /// In pt, this message translates to:
  /// **'INATIVO'**
  String get coverageContractStatusInactive;

  /// No description provided for @coverageValidityLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vigência: {period}'**
  String coverageValidityLabel(String period);

  /// No description provided for @coverageNextReviewLabel.
  ///
  /// In pt, this message translates to:
  /// **'Próx. revisão: {date}'**
  String coverageNextReviewLabel(String date);

  /// No description provided for @coverageProductsSectionTitle.
  ///
  /// In pt, this message translates to:
  /// **'Veja aqui todos os produtos e suas coberturas'**
  String get coverageProductsSectionTitle;

  /// No description provided for @coverageIncludedSectionTitle.
  ///
  /// In pt, this message translates to:
  /// **'O que está incluído'**
  String get coverageIncludedSectionTitle;

  /// No description provided for @coverageClubDefaultTitle.
  ///
  /// In pt, this message translates to:
  /// **'Clube'**
  String get coverageClubDefaultTitle;

  /// No description provided for @paymentsLabelCredit.
  ///
  /// In pt, this message translates to:
  /// **'Crédito'**
  String get paymentsLabelCredit;

  /// No description provided for @paymentsLabelExchange.
  ///
  /// In pt, this message translates to:
  /// **'Trocar'**
  String get paymentsLabelExchange;

  /// No description provided for @paymentsLabelCancelInfo.
  ///
  /// In pt, this message translates to:
  /// **'Você poderá cancelar sua assinatura a qualquer momento através do nosso canal de atendimento.'**
  String get paymentsLabelCancelInfo;

  /// No description provided for @paymentsButtonLearnMore.
  ///
  /// In pt, this message translates to:
  /// **'saiba mais'**
  String get paymentsButtonLearnMore;

  /// No description provided for @paymentsLabelPendingInstallment.
  ///
  /// In pt, this message translates to:
  /// **'Parcela pendente'**
  String get paymentsLabelPendingInstallment;

  /// No description provided for @paymentsLabelProcessingNotConfirmed.
  ///
  /// In pt, this message translates to:
  /// **'O processamento do pagamento ainda não foi confirmado pela administradora do cartão.'**
  String get paymentsLabelProcessingNotConfirmed;

  /// No description provided for @paymentsLabelOperatorInternalReasons.
  ///
  /// In pt, this message translates to:
  /// **'Essa situação pode ocorrer por motivos internos da operadora.'**
  String get paymentsLabelOperatorInternalReasons;

  /// No description provided for @paymentsLabelSuggestContactCardCenter.
  ///
  /// In pt, this message translates to:
  /// **'Sugerimos entrar em contato com a central do seu cartão para verificar a liberação da cobrança.'**
  String get paymentsLabelSuggestContactCardCenter;

  /// No description provided for @paymentsLabelUnprocessedInstallment.
  ///
  /// In pt, this message translates to:
  /// **'Parcela não processada'**
  String get paymentsLabelUnprocessedInstallment;

  /// No description provided for @paymentsLabelChargeFailed.
  ///
  /// In pt, this message translates to:
  /// **'Não conseguimos realizar a cobrança da parcela do seguro no seu cartão de crédito.'**
  String get paymentsLabelChargeFailed;

  /// No description provided for @paymentsLabelDebitNotConcluded.
  ///
  /// In pt, this message translates to:
  /// **'A parcela que estava programada para débito não foi concluída, gerando uma pendência financeira.'**
  String get paymentsLabelDebitNotConcluded;

  /// No description provided for @paymentsLabelManualPaymentRequired.
  ///
  /// In pt, this message translates to:
  /// **'Para manter seu contrato ativo e garantir que sua cobertura não seja interrompida, essa parcela precisa ser quitada manualmente.'**
  String get paymentsLabelManualPaymentRequired;

  /// No description provided for @paymentsLabelImportant.
  ///
  /// In pt, this message translates to:
  /// **'Importante:'**
  String get paymentsLabelImportant;

  /// No description provided for @paymentsLabelCannotTransferOpenInstallment.
  ///
  /// In pt, this message translates to:
  /// **'Não é possível transferir esta parcela em aberto para o cartão de crédito.'**
  String get paymentsLabelCannotTransferOpenInstallment;

  /// No description provided for @paymentsLabelUpdateCardForNextCharges.
  ///
  /// In pt, this message translates to:
  /// **'Para as próximas parcelas, atualize os dados do seu cartão de crédito, ou faça uma troca para um novo cartão, assim as próximas cobranças voltam a ocorrer normalmente no cartão.'**
  String get paymentsLabelUpdateCardForNextCharges;

  /// No description provided for @paymentsButtonUnderstandIssue.
  ///
  /// In pt, this message translates to:
  /// **'Entenda o problema'**
  String get paymentsButtonUnderstandIssue;

  /// No description provided for @paymentsButtonPayPix.
  ///
  /// In pt, this message translates to:
  /// **'Pagar via pix'**
  String get paymentsButtonPayPix;

  /// No description provided for @paymentsLabelNeedHelp.
  ///
  /// In pt, this message translates to:
  /// **'Preciso de ajuda'**
  String get paymentsLabelNeedHelp;

  /// No description provided for @paymentsLabelDueDate.
  ///
  /// In pt, this message translates to:
  /// **'Vencimento em'**
  String get paymentsLabelDueDate;

  /// No description provided for @paymentsLabelMonthlyAmount.
  ///
  /// In pt, this message translates to:
  /// **'Valor mensal de'**
  String get paymentsLabelMonthlyAmount;

  /// No description provided for @paymentsLabelInvoice.
  ///
  /// In pt, this message translates to:
  /// **'Parcela'**
  String get paymentsLabelInvoice;

  /// No description provided for @paymentsButtonSeeDetails.
  ///
  /// In pt, this message translates to:
  /// **'Ver detalhes'**
  String get paymentsButtonSeeDetails;

  /// No description provided for @paymentsLabelWhatHappened.
  ///
  /// In pt, this message translates to:
  /// **'O que aconteceu:'**
  String get paymentsLabelWhatHappened;

  /// No description provided for @paymentsLabelDebitNotConcludedInfo.
  ///
  /// In pt, this message translates to:
  /// **'A parcela que estava programada para débito não foi concluída, gerando uma pendência financeira.'**
  String get paymentsLabelDebitNotConcludedInfo;

  /// No description provided for @paymentsLabelManualPaymentReminder.
  ///
  /// In pt, this message translates to:
  /// **'Para manter seu contrato ativo e garantir que sua cobertura não seja interrompida, essa parcela precisa ser quitada manualmente.'**
  String get paymentsLabelManualPaymentReminder;

  /// No description provided for @paymentsLabelHowToRegularize.
  ///
  /// In pt, this message translates to:
  /// **'Como regularizar:'**
  String get paymentsLabelHowToRegularize;

  /// No description provided for @paymentsLabelImmediatePixPayment.
  ///
  /// In pt, this message translates to:
  /// **'Faça a regularização imediata do pagamento via PIX.'**
  String get paymentsLabelImmediatePixPayment;

  /// No description provided for @paymentsLabelOperationalRequirement.
  ///
  /// In pt, this message translates to:
  /// **'Esse procedimento atende uma exigência operacional tanto da Seguradora parceira quanto da instituição financeira responsável pelas cobranças, e visa garantir que o seguro permaneça válido sem lacunas de cobertura.'**
  String get paymentsLabelOperationalRequirement;

  /// No description provided for @paymentsLabelCannotTransferOpenInstallmentDetailed.
  ///
  /// In pt, this message translates to:
  /// **'Por exigência da Seguradora e da instituição financeira, não é possível transferir essa parcela em aberto para o cartão.'**
  String get paymentsLabelCannotTransferOpenInstallmentDetailed;

  /// No description provided for @paymentsLabelNextChargesOnCard.
  ///
  /// In pt, this message translates to:
  /// **'As próximas parcelas voltam a ser cobradas diretamente no cartão de crédito atualizado.'**
  String get paymentsLabelNextChargesOnCard;

  /// No description provided for @paymentsLabelAvoidCancellationPix.
  ///
  /// In pt, this message translates to:
  /// **'Para evitar o cancelamento do seu seguro, verifique com a operadora do seu cartão o motivo da pendência e realize a regularização do pagamento via PIX.'**
  String get paymentsLabelAvoidCancellationPix;

  /// No description provided for @paymentsLabelWeAreHereToHelp.
  ///
  /// In pt, this message translates to:
  /// **'Estamos aqui para te ajudar. Se precisar de suporte, nossa equipe está a disposição para garantir que sua cobertura continue ativa.'**
  String get paymentsLabelWeAreHereToHelp;

  /// No description provided for @paymentsLabelWeUnderstandSituation.
  ///
  /// In pt, this message translates to:
  /// **'Entendemos que situações como essa podem gerar desconforto, e por isso reforçamos nosso compromisso de transparência e apoio em todo o processo.'**
  String get paymentsLabelWeUnderstandSituation;

  /// No description provided for @paymentsLabelPixCodeCopied.
  ///
  /// In pt, this message translates to:
  /// **'Você copiou o código pix'**
  String get paymentsLabelPixCodeCopied;

  /// No description provided for @paymentsLabelcreditCardToastAddSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Cartão adicionado com sucesso'**
  String get paymentsLabelcreditCardToastAddSuccess;

  /// No description provided for @creditCardLabelSetDefaultError.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao definir cartão como principal'**
  String get creditCardLabelSetDefaultError;

  /// No description provided for @creditCardLabelSetDefaultSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Cartão definido como principal com sucesso'**
  String get creditCardLabelSetDefaultSuccess;

  /// No description provided for @creditCardLabelChangedCardSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Cartão alterado com sucesso'**
  String get creditCardLabelChangedCardSuccess;

  /// No description provided for @creditCardLabelChangeError.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao alterar cartão'**
  String get creditCardLabelChangeError;

  /// No description provided for @creditCardLabelChangeCard.
  ///
  /// In pt, this message translates to:
  /// **'Trocar cartão'**
  String get creditCardLabelChangeCard;

  /// No description provided for @creditCardLabelExpiresOn.
  ///
  /// In pt, this message translates to:
  /// **'Expira em'**
  String get creditCardLabelExpiresOn;

  /// No description provided for @creditCardLabelCardNumber.
  ///
  /// In pt, this message translates to:
  /// **'Número do cartão'**
  String get creditCardLabelCardNumber;

  /// No description provided for @creditCardLabelCardName.
  ///
  /// In pt, this message translates to:
  /// **'Nome do cartão'**
  String get creditCardLabelCardName;

  /// No description provided for @creditCardLabelAddNewCard.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar novo cartão'**
  String get creditCardLabelAddNewCard;

  /// No description provided for @creditCardLabelValidity.
  ///
  /// In pt, this message translates to:
  /// **'Validade'**
  String get creditCardLabelValidity;

  /// No description provided for @creditCardLabelCards.
  ///
  /// In pt, this message translates to:
  /// **'Cartões'**
  String get creditCardLabelCards;

  /// No description provided for @creditCardLabelMakePrimary.
  ///
  /// In pt, this message translates to:
  /// **'Tornar cartão principal'**
  String get creditCardLabelMakePrimary;

  /// No description provided for @creditCardLabelDelete.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get creditCardLabelDelete;

  /// No description provided for @creditCardLabelDeleteConfirmation.
  ///
  /// In pt, this message translates to:
  /// **'Esse cartão será excluído da sua conta. Deseja continuar?'**
  String get creditCardLabelDeleteConfirmation;

  /// No description provided for @creditCardButtonCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get creditCardButtonCancel;

  /// No description provided for @creditCardButtonDeleteCard.
  ///
  /// In pt, this message translates to:
  /// **'Excluir cartão'**
  String get creditCardButtonDeleteCard;

  /// No description provided for @creditCardLabelFillCardNumber.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o número do cartão'**
  String get creditCardLabelFillCardNumber;

  /// No description provided for @creditCardLabelFillCardName.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o nome do cartão'**
  String get creditCardLabelFillCardName;

  /// No description provided for @creditCardLabelFillCvv.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o CVV'**
  String get creditCardLabelFillCvv;

  /// No description provided for @creditCardLabelFillExpiryDate.
  ///
  /// In pt, this message translates to:
  /// **'Preencha a data de validade do cartão'**
  String get creditCardLabelFillExpiryDate;

  /// No description provided for @creditCardButtonAdd.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get creditCardButtonAdd;

  /// No description provided for @creditCardInvalidDate.
  ///
  /// In pt, this message translates to:
  /// **'Data inválida'**
  String get creditCardInvalidDate;

  /// No description provided for @creditCardLabelDeleted.
  ///
  /// In pt, this message translates to:
  /// **'Cartão excluído'**
  String get creditCardLabelDeleted;

  /// No description provided for @creditCardLabelDeleteError.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao excluir cartão'**
  String get creditCardLabelDeleteError;

  /// No description provided for @creditCardLabelAdded.
  ///
  /// In pt, this message translates to:
  /// **'Cartão adicionado'**
  String get creditCardLabelAdded;

  /// No description provided for @creditCardLabelAddError.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao adicionar cartão'**
  String get creditCardLabelAddError;

  /// No description provided for @creditCardAddressValidatorFillStreet.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo rua'**
  String get creditCardAddressValidatorFillStreet;

  /// No description provided for @creditCardAddressValidatorInvalidStreet.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma rua válida'**
  String get creditCardAddressValidatorInvalidStreet;

  /// No description provided for @creditCardAddressValidatorShortStreet.
  ///
  /// In pt, this message translates to:
  /// **'A rua deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortStreet;

  /// No description provided for @creditCardAddressValidatorFillNumber.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo número'**
  String get creditCardAddressValidatorFillNumber;

  /// No description provided for @creditCardAddressValidatorInvalidNumber.
  ///
  /// In pt, this message translates to:
  /// **'Insira um número válido'**
  String get creditCardAddressValidatorInvalidNumber;

  /// No description provided for @creditCardAddressValidatorShortNumber.
  ///
  /// In pt, this message translates to:
  /// **'O número deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortNumber;

  /// No description provided for @creditCardAddressValidatorFillZipCode.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo CEP'**
  String get creditCardAddressValidatorFillZipCode;

  /// No description provided for @creditCardAddressValidatorInvalidZipCode.
  ///
  /// In pt, this message translates to:
  /// **'Insira um CEP válido'**
  String get creditCardAddressValidatorInvalidZipCode;

  /// No description provided for @creditCardAddressValidatorShortZipCode.
  ///
  /// In pt, this message translates to:
  /// **'O CEP deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortZipCode;

  /// No description provided for @creditCardAddressValidatorFillCity.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo cidade'**
  String get creditCardAddressValidatorFillCity;

  /// No description provided for @creditCardAddressValidatorInvalidCity.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma cidade válida'**
  String get creditCardAddressValidatorInvalidCity;

  /// No description provided for @creditCardAddressValidatorShortCity.
  ///
  /// In pt, this message translates to:
  /// **'A cidade deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortCity;

  /// No description provided for @creditCardAddressValidatorFillUF.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo UF'**
  String get creditCardAddressValidatorFillUF;

  /// No description provided for @creditCardAddressValidatorInvalidUF.
  ///
  /// In pt, this message translates to:
  /// **'Insira uma UF válida'**
  String get creditCardAddressValidatorInvalidUF;

  /// No description provided for @creditCardAddressValidatorShortUF.
  ///
  /// In pt, this message translates to:
  /// **'A UF deve ter mais de 2 caracteres'**
  String get creditCardAddressValidatorShortUF;

  /// No description provided for @creditCardAddressValidatorFillCountry.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo país'**
  String get creditCardAddressValidatorFillCountry;

  /// No description provided for @creditCardAddressValidatorInvalidCountry.
  ///
  /// In pt, this message translates to:
  /// **'Insira um país válido'**
  String get creditCardAddressValidatorInvalidCountry;

  /// No description provided for @creditCardAddressValidatorShortCountry.
  ///
  /// In pt, this message translates to:
  /// **'O país deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortCountry;

  /// No description provided for @creditCardAddressValidatorInvalidStreetName.
  ///
  /// In pt, this message translates to:
  /// **'Insira um nome de rua válido'**
  String get creditCardAddressValidatorInvalidStreetName;

  /// No description provided for @creditCardAddressValidatorShortStreetName.
  ///
  /// In pt, this message translates to:
  /// **'O nome da rua deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortStreetName;

  /// No description provided for @creditCardAddressValidatorFillNeighborhood.
  ///
  /// In pt, this message translates to:
  /// **'Preencha o campo bairro'**
  String get creditCardAddressValidatorFillNeighborhood;

  /// No description provided for @creditCardAddressValidatorInvalidNeighborhood.
  ///
  /// In pt, this message translates to:
  /// **'Insira um bairro válido'**
  String get creditCardAddressValidatorInvalidNeighborhood;

  /// No description provided for @creditCardAddressValidatorShortNeighborhood.
  ///
  /// In pt, this message translates to:
  /// **'O bairro deve ter mais de 3 caracteres'**
  String get creditCardAddressValidatorShortNeighborhood;

  /// No description provided for @creditCardAddressLabelStreet.
  ///
  /// In pt, this message translates to:
  /// **'Rua'**
  String get creditCardAddressLabelStreet;

  /// No description provided for @creditCardAddressLabelNumber.
  ///
  /// In pt, this message translates to:
  /// **'Número'**
  String get creditCardAddressLabelNumber;

  /// No description provided for @creditCardAddressLabelComplement.
  ///
  /// In pt, this message translates to:
  /// **'Complemento'**
  String get creditCardAddressLabelComplement;

  /// No description provided for @creditCardAddressLabelZipCode.
  ///
  /// In pt, this message translates to:
  /// **'CEP'**
  String get creditCardAddressLabelZipCode;

  /// No description provided for @creditCardAddressLabelCity.
  ///
  /// In pt, this message translates to:
  /// **'Cidade'**
  String get creditCardAddressLabelCity;

  /// No description provided for @creditCardAddressLabelUF.
  ///
  /// In pt, this message translates to:
  /// **'UF'**
  String get creditCardAddressLabelUF;

  /// No description provided for @creditCardAddressLabelNeighborhood.
  ///
  /// In pt, this message translates to:
  /// **'Bairro'**
  String get creditCardAddressLabelNeighborhood;

  /// No description provided for @creditCardLabelTaxAddress.
  ///
  /// In pt, this message translates to:
  /// **'Endereço fiscal'**
  String get creditCardLabelTaxAddress;

  /// No description provided for @creditCardLabelUseTaxAddress.
  ///
  /// In pt, this message translates to:
  /// **'Usar o endereço do contrato para emissão da nota fiscal'**
  String get creditCardLabelUseTaxAddress;

  /// No description provided for @benefitsUseCoupon.
  ///
  /// In pt, this message translates to:
  /// **'Use o cupom: {coupon}'**
  String benefitsUseCoupon(String coupon);

  /// No description provided for @benefitsButtonWantSave.
  ///
  /// In pt, this message translates to:
  /// **'Quero economizar'**
  String get benefitsButtonWantSave;

  /// No description provided for @benefitsDescription.
  ///
  /// In pt, this message translates to:
  /// **'Aproveite os benefícios disponíveis para você e economize no que importa.'**
  String get benefitsDescription;

  /// No description provided for @benefitsTextToYou.
  ///
  /// In pt, this message translates to:
  /// **'Para você'**
  String get benefitsTextToYou;

  /// No description provided for @benefitsTextOff.
  ///
  /// In pt, this message translates to:
  /// **'OFF'**
  String get benefitsTextOff;

  /// No description provided for @defaultComingSoon.
  ///
  /// In pt, this message translates to:
  /// **'Em breve'**
  String get defaultComingSoon;

  /// No description provided for @searchBarModel.
  ///
  /// In pt, this message translates to:
  /// **'Buscar modelo'**
  String get searchBarModel;

  /// No description provided for @searchForNearbyStore.
  ///
  /// In pt, this message translates to:
  /// **'Buscar loja mais próxima'**
  String get searchForNearbyStore;

  /// No description provided for @assistanceSupport24h.
  ///
  /// In pt, this message translates to:
  /// **'Central de atendimento ao cliente 24h'**
  String get assistanceSupport24h;

  /// No description provided for @assistanceButtonCall.
  ///
  /// In pt, this message translates to:
  /// **'Ligar'**
  String get assistanceButtonCall;

  /// No description provided for @assistanceButtonCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get assistanceButtonCancel;

  /// No description provided for @ariIA.
  ///
  /// In pt, this message translates to:
  /// **'Ari IA'**
  String get ariIA;

  /// No description provided for @scheduleServiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Agendar serviço'**
  String get scheduleServiceTitle;

  /// No description provided for @scheduleServiceShortcutHistory.
  ///
  /// In pt, this message translates to:
  /// **'Histórico'**
  String get scheduleServiceShortcutHistory;

  /// No description provided for @scheduleServiceHistoryEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não tem serviços concluídos.'**
  String get scheduleServiceHistoryEmpty;

  /// No description provided for @scheduleServiceHistoryDone.
  ///
  /// In pt, this message translates to:
  /// **'Concluído'**
  String get scheduleServiceHistoryDone;

  /// No description provided for @scheduleServiceHistoryAppointmentLabel.
  ///
  /// In pt, this message translates to:
  /// **'Agendamento'**
  String get scheduleServiceHistoryAppointmentLabel;

  /// No description provided for @scheduleServiceHistoryOrderLabel.
  ///
  /// In pt, this message translates to:
  /// **'Ordem de serviço'**
  String get scheduleServiceHistoryOrderLabel;

  /// No description provided for @scheduleServiceOrderDetailsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do serviço'**
  String get scheduleServiceOrderDetailsTitle;

  /// No description provided for @scheduleServiceOrderDetailsProblem.
  ///
  /// In pt, this message translates to:
  /// **'Problema relatado'**
  String get scheduleServiceOrderDetailsProblem;

  /// No description provided for @scheduleServiceOrderDetailsDiagnosis.
  ///
  /// In pt, this message translates to:
  /// **'Diagnóstico'**
  String get scheduleServiceOrderDetailsDiagnosis;

  /// No description provided for @scheduleServiceOrderDetailsItems.
  ///
  /// In pt, this message translates to:
  /// **'Serviços e peças'**
  String get scheduleServiceOrderDetailsItems;

  /// No description provided for @scheduleServiceOrderDetailsChecklist.
  ///
  /// In pt, this message translates to:
  /// **'Inspeção'**
  String get scheduleServiceOrderDetailsChecklist;

  /// No description provided for @scheduleServiceOrderDetailsTotal.
  ///
  /// In pt, this message translates to:
  /// **'Total'**
  String get scheduleServiceOrderDetailsTotal;

  /// No description provided for @scheduleServiceShortcutSupport.
  ///
  /// In pt, this message translates to:
  /// **'Suporte'**
  String get scheduleServiceShortcutSupport;

  /// No description provided for @scheduleServiceShortcutAppointments.
  ///
  /// In pt, this message translates to:
  /// **'Agendamentos'**
  String get scheduleServiceShortcutAppointments;

  /// No description provided for @scheduleServiceShortcutOpenOrders.
  ///
  /// In pt, this message translates to:
  /// **'Em andamento'**
  String get scheduleServiceShortcutOpenOrders;

  /// No description provided for @scheduleServiceAppointmentsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Meus agendamentos'**
  String get scheduleServiceAppointmentsTitle;

  /// No description provided for @scheduleServiceAppointmentsEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Você ainda não tem agendamentos em aberto.'**
  String get scheduleServiceAppointmentsEmpty;

  /// No description provided for @scheduleServiceOpenOrdersTitle.
  ///
  /// In pt, this message translates to:
  /// **'Serviços em andamento'**
  String get scheduleServiceOpenOrdersTitle;

  /// No description provided for @scheduleServiceOpenOrdersEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum serviço em andamento agora.'**
  String get scheduleServiceOpenOrdersEmpty;

  /// No description provided for @scheduleServiceStatusInProgress.
  ///
  /// In pt, this message translates to:
  /// **'Em andamento'**
  String get scheduleServiceStatusInProgress;

  /// No description provided for @scheduleServiceAppointmentStatusPending.
  ///
  /// In pt, this message translates to:
  /// **'Aguardando'**
  String get scheduleServiceAppointmentStatusPending;

  /// No description provided for @scheduleServiceAppointmentStatusConfirmed.
  ///
  /// In pt, this message translates to:
  /// **'Confirmado'**
  String get scheduleServiceAppointmentStatusConfirmed;

  /// No description provided for @scheduleServiceAppointmentStatusCanceled.
  ///
  /// In pt, this message translates to:
  /// **'Cancelado'**
  String get scheduleServiceAppointmentStatusCanceled;

  /// No description provided for @scheduleServiceAppointmentStatusReschedule.
  ///
  /// In pt, this message translates to:
  /// **'Novo horário'**
  String get scheduleServiceAppointmentStatusReschedule;

  /// No description provided for @scheduleServiceAppointmentCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar agendamento'**
  String get scheduleServiceAppointmentCancel;

  /// No description provided for @scheduleServiceAppointmentCancelTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar agendamento?'**
  String get scheduleServiceAppointmentCancelTitle;

  /// No description provided for @scheduleServiceAppointmentCancelMessage.
  ///
  /// In pt, this message translates to:
  /// **'A loja vai ser avisada. Você pode agendar de novo quando quiser.'**
  String get scheduleServiceAppointmentCancelMessage;

  /// No description provided for @scheduleServiceAppointmentCancelConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get scheduleServiceAppointmentCancelConfirm;

  /// No description provided for @scheduleServiceAppointmentKeep.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get scheduleServiceAppointmentKeep;

  /// No description provided for @scheduleServiceRescheduleTitle.
  ///
  /// In pt, this message translates to:
  /// **'A loja propôs um novo horário'**
  String get scheduleServiceRescheduleTitle;

  /// No description provided for @scheduleServiceRescheduleAccept.
  ///
  /// In pt, this message translates to:
  /// **'Aceitar'**
  String get scheduleServiceRescheduleAccept;

  /// No description provided for @scheduleServiceRescheduleRefuse.
  ///
  /// In pt, this message translates to:
  /// **'Recusar'**
  String get scheduleServiceRescheduleRefuse;

  /// No description provided for @scheduleServiceShortcutQuotes.
  ///
  /// In pt, this message translates to:
  /// **'Orçamentos'**
  String get scheduleServiceShortcutQuotes;

  /// No description provided for @scheduleServiceNextRevisionTitle.
  ///
  /// In pt, this message translates to:
  /// **'Próxima revisão sugerida'**
  String get scheduleServiceNextRevisionTitle;

  /// No description provided for @scheduleServiceStoreServicesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Serviços desta loja'**
  String get scheduleServiceStoreServicesTitle;

  /// No description provided for @scheduleServiceStoreServicesFrom.
  ///
  /// In pt, this message translates to:
  /// **'a partir de'**
  String get scheduleServiceStoreServicesFrom;

  /// No description provided for @scheduleServiceQuotesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Meus orçamentos'**
  String get scheduleServiceQuotesTitle;

  /// No description provided for @scheduleServiceQuotesEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Você não tem orçamentos por aqui.'**
  String get scheduleServiceQuotesEmpty;

  /// No description provided for @scheduleServiceQuoteDetailsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Orçamento'**
  String get scheduleServiceQuoteDetailsTitle;

  /// No description provided for @scheduleServiceQuoteStatusWaiting.
  ///
  /// In pt, this message translates to:
  /// **'Aguardando você'**
  String get scheduleServiceQuoteStatusWaiting;

  /// No description provided for @scheduleServiceQuoteStatusApproved.
  ///
  /// In pt, this message translates to:
  /// **'Aprovado'**
  String get scheduleServiceQuoteStatusApproved;

  /// No description provided for @scheduleServiceQuoteStatusRefused.
  ///
  /// In pt, this message translates to:
  /// **'Recusado'**
  String get scheduleServiceQuoteStatusRefused;

  /// No description provided for @scheduleServiceQuoteMechanicNotes.
  ///
  /// In pt, this message translates to:
  /// **'Observação da oficina'**
  String get scheduleServiceQuoteMechanicNotes;

  /// No description provided for @scheduleServiceQuoteClientNotes.
  ///
  /// In pt, this message translates to:
  /// **'Sua observação'**
  String get scheduleServiceQuoteClientNotes;

  /// No description provided for @scheduleServiceQuoteItems.
  ///
  /// In pt, this message translates to:
  /// **'Itens do orçamento'**
  String get scheduleServiceQuoteItems;

  /// No description provided for @scheduleServiceQuoteItemsHint.
  ///
  /// In pt, this message translates to:
  /// **'Desmarque o que você não quer fazer agora.'**
  String get scheduleServiceQuoteItemsHint;

  /// No description provided for @scheduleServiceQuoteMedia.
  ///
  /// In pt, this message translates to:
  /// **'Vídeo e fotos'**
  String get scheduleServiceQuoteMedia;

  /// No description provided for @scheduleServiceQuoteMediaVideo.
  ///
  /// In pt, this message translates to:
  /// **'Vídeo da oficina'**
  String get scheduleServiceQuoteMediaVideo;

  /// No description provided for @scheduleServiceQuoteMediaPhoto.
  ///
  /// In pt, this message translates to:
  /// **'Foto da oficina'**
  String get scheduleServiceQuoteMediaPhoto;

  /// No description provided for @scheduleServiceQuoteMediaOpen.
  ///
  /// In pt, this message translates to:
  /// **'Abrir'**
  String get scheduleServiceQuoteMediaOpen;

  /// No description provided for @scheduleServiceQuoteTotal.
  ///
  /// In pt, this message translates to:
  /// **'Total aprovado'**
  String get scheduleServiceQuoteTotal;

  /// No description provided for @scheduleServiceQuoteApprove.
  ///
  /// In pt, this message translates to:
  /// **'Aprovar e assinar'**
  String get scheduleServiceQuoteApprove;

  /// No description provided for @scheduleServiceQuoteRefuse.
  ///
  /// In pt, this message translates to:
  /// **'Recusar'**
  String get scheduleServiceQuoteRefuse;

  /// No description provided for @scheduleServiceQuoteRefuseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Recusar orçamento?'**
  String get scheduleServiceQuoteRefuseTitle;

  /// No description provided for @scheduleServiceQuoteRefuseHint.
  ///
  /// In pt, this message translates to:
  /// **'Conte para a oficina o motivo. Isso ajuda a refazer o orçamento.'**
  String get scheduleServiceQuoteRefuseHint;

  /// No description provided for @scheduleServiceQuoteRefuseConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Enviar recusa'**
  String get scheduleServiceQuoteRefuseConfirm;

  /// No description provided for @scheduleServiceQuoteEmptySelection.
  ///
  /// In pt, this message translates to:
  /// **'Marque ao menos um item para aprovar, ou recuse o orçamento.'**
  String get scheduleServiceQuoteEmptySelection;

  /// No description provided for @scheduleServiceQuoteApproved.
  ///
  /// In pt, this message translates to:
  /// **'Orçamento aprovado. A oficina vai abrir a ordem de serviço.'**
  String get scheduleServiceQuoteApproved;

  /// No description provided for @scheduleServiceQuoteRefused.
  ///
  /// In pt, this message translates to:
  /// **'Recusa enviada para a oficina.'**
  String get scheduleServiceQuoteRefused;

  /// No description provided for @signatureDialogTitle.
  ///
  /// In pt, this message translates to:
  /// **'Assinar a aprovação'**
  String get signatureDialogTitle;

  /// No description provided for @signatureDialogHint.
  ///
  /// In pt, this message translates to:
  /// **'Assine com o dedo no quadro abaixo.'**
  String get signatureDialogHint;

  /// No description provided for @signatureDialogClear.
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get signatureDialogClear;

  /// No description provided for @signatureDialogCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get signatureDialogCancel;

  /// No description provided for @signatureDialogConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get signatureDialogConfirm;

  /// No description provided for @scheduleServiceButtonNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get scheduleServiceButtonNext;

  /// No description provided for @scheduleServiceEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum tipo de serviço disponível no momento.'**
  String get scheduleServiceEmpty;

  /// No description provided for @scheduleServiceDetailsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do Serviço'**
  String get scheduleServiceDetailsTitle;

  /// No description provided for @scheduleServiceCalendarTitle.
  ///
  /// In pt, this message translates to:
  /// **'Agendar serviço'**
  String get scheduleServiceCalendarTitle;

  /// No description provided for @scheduleServiceDefaultName.
  ///
  /// In pt, this message translates to:
  /// **'Serviço'**
  String get scheduleServiceDefaultName;

  /// No description provided for @scheduleServiceCalendarDescription.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o local e a data mais convenientes para realizar seu atendimento.'**
  String get scheduleServiceCalendarDescription;

  /// No description provided for @scheduleServiceCalendarLocal.
  ///
  /// In pt, this message translates to:
  /// **'Local'**
  String get scheduleServiceCalendarLocal;

  /// No description provided for @scheduleServiceCalendarSelectStore.
  ///
  /// In pt, this message translates to:
  /// **'Oficinas e pontos parceiros'**
  String get scheduleServiceCalendarSelectStore;

  /// No description provided for @scheduleServiceCalendarAvailableSlots.
  ///
  /// In pt, this message translates to:
  /// **'Horários disponíveis'**
  String get scheduleServiceCalendarAvailableSlots;

  /// No description provided for @scheduleServiceCalendarNoSlots.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum horário disponível para esta data.'**
  String get scheduleServiceCalendarNoSlots;

  /// No description provided for @scheduleServiceCalendarBook.
  ///
  /// In pt, this message translates to:
  /// **'Agendar'**
  String get scheduleServiceCalendarBook;

  /// No description provided for @scheduleServiceCalendarRequestButton.
  ///
  /// In pt, this message translates to:
  /// **'Solicitar agendamento'**
  String get scheduleServiceCalendarRequestButton;

  /// No description provided for @scheduleServiceStoreTitle.
  ///
  /// In pt, this message translates to:
  /// **'Lojas disponíveis'**
  String get scheduleServiceStoreTitle;

  /// No description provided for @scheduleServiceStoreEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma loja disponível no momento.'**
  String get scheduleServiceStoreEmpty;

  /// No description provided for @scheduleServiceStoreSelect.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar'**
  String get scheduleServiceStoreSelect;

  /// No description provided for @scheduleServiceStoreHint.
  ///
  /// In pt, this message translates to:
  /// **'Toque na oficina onde você deseja agendar.'**
  String get scheduleServiceStoreHint;

  /// No description provided for @scheduleServiceStoreCardSelect.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar esta oficina'**
  String get scheduleServiceStoreCardSelect;

  /// No description provided for @scheduleServiceStoreCardSelected.
  ///
  /// In pt, this message translates to:
  /// **'Oficina selecionada'**
  String get scheduleServiceStoreCardSelected;

  /// No description provided for @scheduleServiceSummaryWhatsappField.
  ///
  /// In pt, this message translates to:
  /// **'Seu WhatsApp para contato'**
  String get scheduleServiceSummaryWhatsappField;

  /// No description provided for @scheduleServiceSummaryWhatsappSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'No número informado acima'**
  String get scheduleServiceSummaryWhatsappSubtitle;

  /// No description provided for @scheduleServiceSummaryWhatsappRequired.
  ///
  /// In pt, this message translates to:
  /// **'Informe seu WhatsApp para continuar'**
  String get scheduleServiceSummaryWhatsappRequired;

  /// No description provided for @scheduleServiceDetailsLabelVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Veículo'**
  String get scheduleServiceDetailsLabelVehicle;

  /// No description provided for @scheduleServiceDetailsHintVehicle.
  ///
  /// In pt, this message translates to:
  /// **'Nome do veículo'**
  String get scheduleServiceDetailsHintVehicle;

  /// No description provided for @scheduleServiceDetailsLabelKm.
  ///
  /// In pt, this message translates to:
  /// **'Km'**
  String get scheduleServiceDetailsLabelKm;

  /// No description provided for @scheduleServiceDetailsLabelObservations.
  ///
  /// In pt, this message translates to:
  /// **'Observações'**
  String get scheduleServiceDetailsLabelObservations;

  /// No description provided for @scheduleServiceDetailsHintObservations.
  ///
  /// In pt, this message translates to:
  /// **'Escreva aqui observações ou necessidades especiais do seu veículo.'**
  String get scheduleServiceDetailsHintObservations;

  /// No description provided for @calendarMonthJanuary.
  ///
  /// In pt, this message translates to:
  /// **'janeiro'**
  String get calendarMonthJanuary;

  /// No description provided for @calendarMonthFebruary.
  ///
  /// In pt, this message translates to:
  /// **'fevereiro'**
  String get calendarMonthFebruary;

  /// No description provided for @calendarMonthMarch.
  ///
  /// In pt, this message translates to:
  /// **'março'**
  String get calendarMonthMarch;

  /// No description provided for @calendarMonthApril.
  ///
  /// In pt, this message translates to:
  /// **'abril'**
  String get calendarMonthApril;

  /// No description provided for @calendarMonthMay.
  ///
  /// In pt, this message translates to:
  /// **'maio'**
  String get calendarMonthMay;

  /// No description provided for @calendarMonthJune.
  ///
  /// In pt, this message translates to:
  /// **'junho'**
  String get calendarMonthJune;

  /// No description provided for @calendarMonthJuly.
  ///
  /// In pt, this message translates to:
  /// **'julho'**
  String get calendarMonthJuly;

  /// No description provided for @calendarMonthAugust.
  ///
  /// In pt, this message translates to:
  /// **'agosto'**
  String get calendarMonthAugust;

  /// No description provided for @calendarMonthSeptember.
  ///
  /// In pt, this message translates to:
  /// **'setembro'**
  String get calendarMonthSeptember;

  /// No description provided for @calendarMonthOctober.
  ///
  /// In pt, this message translates to:
  /// **'outubro'**
  String get calendarMonthOctober;

  /// No description provided for @calendarMonthNovember.
  ///
  /// In pt, this message translates to:
  /// **'novembro'**
  String get calendarMonthNovember;

  /// No description provided for @calendarMonthDecember.
  ///
  /// In pt, this message translates to:
  /// **'dezembro'**
  String get calendarMonthDecember;

  /// No description provided for @calendarWeekDayMon.
  ///
  /// In pt, this message translates to:
  /// **'seg.'**
  String get calendarWeekDayMon;

  /// No description provided for @calendarWeekDayTue.
  ///
  /// In pt, this message translates to:
  /// **'ter.'**
  String get calendarWeekDayTue;

  /// No description provided for @calendarWeekDayWed.
  ///
  /// In pt, this message translates to:
  /// **'qua.'**
  String get calendarWeekDayWed;

  /// No description provided for @calendarWeekDayThu.
  ///
  /// In pt, this message translates to:
  /// **'qui.'**
  String get calendarWeekDayThu;

  /// No description provided for @calendarWeekDayFri.
  ///
  /// In pt, this message translates to:
  /// **'sex.'**
  String get calendarWeekDayFri;

  /// No description provided for @calendarWeekDaySat.
  ///
  /// In pt, this message translates to:
  /// **'sáb.'**
  String get calendarWeekDaySat;

  /// No description provided for @calendarWeekDaySun.
  ///
  /// In pt, this message translates to:
  /// **'dom.'**
  String get calendarWeekDaySun;

  /// No description provided for @scheduleServiceSummaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Resumo da solicitação'**
  String get scheduleServiceSummaryTitle;

  /// No description provided for @scheduleServiceSummaryHeading.
  ///
  /// In pt, this message translates to:
  /// **'Revise sua solicitação de agendamento'**
  String get scheduleServiceSummaryHeading;

  /// No description provided for @scheduleServiceSummaryService.
  ///
  /// In pt, this message translates to:
  /// **'Serviço: {name}'**
  String scheduleServiceSummaryService(String name);

  /// No description provided for @scheduleServiceSummaryLabelDate.
  ///
  /// In pt, this message translates to:
  /// **'Data: {date}'**
  String scheduleServiceSummaryLabelDate(String date);

  /// No description provided for @scheduleServiceSummaryLabelTime.
  ///
  /// In pt, this message translates to:
  /// **'Horário: {time}'**
  String scheduleServiceSummaryLabelTime(String time);

  /// No description provided for @scheduleServiceSummaryLabelAddress.
  ///
  /// In pt, this message translates to:
  /// **'Endereço: {address}'**
  String scheduleServiceSummaryLabelAddress(String address);

  /// No description provided for @scheduleServiceSummaryConfirmationTitle.
  ///
  /// In pt, this message translates to:
  /// **'Como você prefere receber a confirmação da loja?'**
  String get scheduleServiceSummaryConfirmationTitle;

  /// No description provided for @scheduleServiceSummaryWhatsapp.
  ///
  /// In pt, this message translates to:
  /// **'WhatsApp'**
  String get scheduleServiceSummaryWhatsapp;

  /// No description provided for @scheduleServiceSummaryEmail.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get scheduleServiceSummaryEmail;

  /// No description provided for @scheduleServiceSummaryNoteText.
  ///
  /// In pt, this message translates to:
  /// **'A loja entrará em contato pelo canal escolhido para confirmar o agendamento. O retorno pode levar até 24h.'**
  String get scheduleServiceSummaryNoteText;

  /// No description provided for @scheduleServiceSummaryButtonSubmit.
  ///
  /// In pt, this message translates to:
  /// **'Enviar solicitação'**
  String get scheduleServiceSummaryButtonSubmit;

  /// No description provided for @scheduleServiceSummaryButtonCancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get scheduleServiceSummaryButtonCancel;

  /// No description provided for @scheduleServiceSummaryWeekMonday.
  ///
  /// In pt, this message translates to:
  /// **'Segunda-feira'**
  String get scheduleServiceSummaryWeekMonday;

  /// No description provided for @scheduleServiceSummaryWeekTuesday.
  ///
  /// In pt, this message translates to:
  /// **'Terça-feira'**
  String get scheduleServiceSummaryWeekTuesday;

  /// No description provided for @scheduleServiceSummaryWeekWednesday.
  ///
  /// In pt, this message translates to:
  /// **'Quarta-feira'**
  String get scheduleServiceSummaryWeekWednesday;

  /// No description provided for @scheduleServiceSummaryWeekThursday.
  ///
  /// In pt, this message translates to:
  /// **'Quinta-feira'**
  String get scheduleServiceSummaryWeekThursday;

  /// No description provided for @scheduleServiceSummaryWeekFriday.
  ///
  /// In pt, this message translates to:
  /// **'Sexta-feira'**
  String get scheduleServiceSummaryWeekFriday;

  /// No description provided for @scheduleServiceSummaryWeekSaturday.
  ///
  /// In pt, this message translates to:
  /// **'Sábado'**
  String get scheduleServiceSummaryWeekSaturday;

  /// No description provided for @scheduleServiceSummaryWeekSunday.
  ///
  /// In pt, this message translates to:
  /// **'Domingo'**
  String get scheduleServiceSummaryWeekSunday;

  /// No description provided for @scheduleServiceSummaryMonthJanuary.
  ///
  /// In pt, this message translates to:
  /// **'janeiro'**
  String get scheduleServiceSummaryMonthJanuary;

  /// No description provided for @scheduleServiceSummaryMonthFebruary.
  ///
  /// In pt, this message translates to:
  /// **'fevereiro'**
  String get scheduleServiceSummaryMonthFebruary;

  /// No description provided for @scheduleServiceSummaryMonthMarch.
  ///
  /// In pt, this message translates to:
  /// **'março'**
  String get scheduleServiceSummaryMonthMarch;

  /// No description provided for @scheduleServiceSummaryMonthApril.
  ///
  /// In pt, this message translates to:
  /// **'abril'**
  String get scheduleServiceSummaryMonthApril;

  /// No description provided for @scheduleServiceSummaryMonthMay.
  ///
  /// In pt, this message translates to:
  /// **'maio'**
  String get scheduleServiceSummaryMonthMay;

  /// No description provided for @scheduleServiceSummaryMonthJune.
  ///
  /// In pt, this message translates to:
  /// **'junho'**
  String get scheduleServiceSummaryMonthJune;

  /// No description provided for @scheduleServiceSummaryMonthJuly.
  ///
  /// In pt, this message translates to:
  /// **'julho'**
  String get scheduleServiceSummaryMonthJuly;

  /// No description provided for @scheduleServiceSummaryMonthAugust.
  ///
  /// In pt, this message translates to:
  /// **'agosto'**
  String get scheduleServiceSummaryMonthAugust;

  /// No description provided for @scheduleServiceSummaryMonthSeptember.
  ///
  /// In pt, this message translates to:
  /// **'setembro'**
  String get scheduleServiceSummaryMonthSeptember;

  /// No description provided for @scheduleServiceSummaryMonthOctober.
  ///
  /// In pt, this message translates to:
  /// **'outubro'**
  String get scheduleServiceSummaryMonthOctober;

  /// No description provided for @scheduleServiceSummaryMonthNovember.
  ///
  /// In pt, this message translates to:
  /// **'novembro'**
  String get scheduleServiceSummaryMonthNovember;

  /// No description provided for @scheduleServiceSummaryMonthDecember.
  ///
  /// In pt, this message translates to:
  /// **'dezembro'**
  String get scheduleServiceSummaryMonthDecember;

  /// No description provided for @scheduleServiceSuccessTitle.
  ///
  /// In pt, this message translates to:
  /// **'Sua solicitação foi enviada com sucesso!'**
  String get scheduleServiceSuccessTitle;

  /// No description provided for @scheduleServiceSuccessSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Aguarde o contato para confirmação.'**
  String get scheduleServiceSuccessSubtitle;

  /// No description provided for @scheduleServiceSuccessButtonHome.
  ///
  /// In pt, this message translates to:
  /// **'Voltar para o início'**
  String get scheduleServiceSuccessButtonHome;

  /// No description provided for @registerVehicleInfoWhatLabel.
  ///
  /// In pt, this message translates to:
  /// **'O que vamos fazer'**
  String get registerVehicleInfoWhatLabel;

  /// No description provided for @registerVehicleInfoItem1Title.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar o veículo'**
  String get registerVehicleInfoItem1Title;

  /// No description provided for @registerVehicleInfoItem1Desc.
  ///
  /// In pt, this message translates to:
  /// **'Informe os dados básicos do seu veículo.'**
  String get registerVehicleInfoItem1Desc;

  /// No description provided for @registerVehicleInfoItem2Title.
  ///
  /// In pt, this message translates to:
  /// **'Ativar a garantia'**
  String get registerVehicleInfoItem2Title;

  /// No description provided for @registerVehicleInfoItem2Desc.
  ///
  /// In pt, this message translates to:
  /// **'Após o cadastro e validação pela franquia, você terá mais 12 meses de garantia para motor e bateria, totalizando 2 anos de proteção, conforme as condições de Termo de Garantia.'**
  String get registerVehicleInfoItem2Desc;

  /// No description provided for @registerVehicleInfoButton.
  ///
  /// In pt, this message translates to:
  /// **'Começar cadastro'**
  String get registerVehicleInfoButton;

  /// No description provided for @registerVehicleTypeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Vamos começar!'**
  String get registerVehicleTypeTitle;

  /// No description provided for @registerVehicleTypeSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Precisamos de algumas informações para cadastrar seu veículo e validar a sua garantia.'**
  String get registerVehicleTypeSubtitle;

  /// No description provided for @registerVehicleTypeQuestion.
  ///
  /// In pt, this message translates to:
  /// **'O veículo é novo ou usado?'**
  String get registerVehicleTypeQuestion;

  /// No description provided for @registerVehicleTypeNew.
  ///
  /// In pt, this message translates to:
  /// **'Novo'**
  String get registerVehicleTypeNew;

  /// No description provided for @registerVehicleTypeNewDesc.
  ///
  /// In pt, this message translates to:
  /// **'0 km'**
  String get registerVehicleTypeNewDesc;

  /// No description provided for @registerVehicleTypeUsed.
  ///
  /// In pt, this message translates to:
  /// **'Usado'**
  String get registerVehicleTypeUsed;

  /// No description provided for @registerVehicleTypeUsedDesc.
  ///
  /// In pt, this message translates to:
  /// **'Segunda mão'**
  String get registerVehicleTypeUsedDesc;

  /// No description provided for @registerVehicleHasInvoice.
  ///
  /// In pt, this message translates to:
  /// **'Possui nota fiscal?'**
  String get registerVehicleHasInvoice;

  /// No description provided for @registerVehicleNoInvoiceWarning.
  ///
  /// In pt, this message translates to:
  /// **'A ativação completa da garantia depende da validação da nota fiscal do veículo e do chassi correspondente.'**
  String get registerVehicleNoInvoiceWarning;

  /// No description provided for @registerVehicleInvoiceTitle.
  ///
  /// In pt, this message translates to:
  /// **'Envie a nota fiscal'**
  String get registerVehicleInvoiceTitle;

  /// No description provided for @registerVehicleInvoiceSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Você pode enviar uma foto ou PDF do documento.'**
  String get registerVehicleInvoiceSubtitle;

  /// No description provided for @registerVehicleInvoiceTakePhoto.
  ///
  /// In pt, this message translates to:
  /// **'Tirar foto'**
  String get registerVehicleInvoiceTakePhoto;

  /// No description provided for @registerVehicleInvoiceSelectFile.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar arquivo'**
  String get registerVehicleInvoiceSelectFile;

  /// No description provided for @registerVehicleInvoiceFormats.
  ///
  /// In pt, this message translates to:
  /// **'Formatos aceitos: JPG, PNG, HEIC e PDF'**
  String get registerVehicleInvoiceFormats;

  /// No description provided for @registerVehicleInvoiceCompleted.
  ///
  /// In pt, this message translates to:
  /// **'Concluído'**
  String get registerVehicleInvoiceCompleted;

  /// No description provided for @registerVehicleInvoiceView.
  ///
  /// In pt, this message translates to:
  /// **'Visualizar'**
  String get registerVehicleInvoiceView;

  /// No description provided for @registerVehicleInvoiceRemove.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get registerVehicleInvoiceRemove;

  /// No description provided for @registerVehicleLoadingDoc.
  ///
  /// In pt, this message translates to:
  /// **'Lendo documento...'**
  String get registerVehicleLoadingDoc;

  /// No description provided for @registerVehiclePurchaseTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados da compra'**
  String get registerVehiclePurchaseTitle;

  /// No description provided for @registerVehiclePurchaseSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Informe os dados da compra para validar a garantia e registrar seu veículo corretamente.'**
  String get registerVehiclePurchaseSubtitle;

  /// No description provided for @registerVehiclePurchaseDate.
  ///
  /// In pt, this message translates to:
  /// **'Data da compra'**
  String get registerVehiclePurchaseDate;

  /// No description provided for @registerVehiclePurchaseDateHint.
  ///
  /// In pt, this message translates to:
  /// **'DD/MM/AAAA'**
  String get registerVehiclePurchaseDateHint;

  /// No description provided for @registerVehiclePurchaseCnpj.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ da loja onde o veículo foi adquirido'**
  String get registerVehiclePurchaseCnpj;

  /// No description provided for @registerVehiclePurchaseCnpjHelper.
  ///
  /// In pt, this message translates to:
  /// **'Você encontra o CNPJ da loja na nota fiscal do veículo.'**
  String get registerVehiclePurchaseCnpjHelper;

  /// No description provided for @registerVehicleStoreDataTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados da loja'**
  String get registerVehicleStoreDataTitle;

  /// No description provided for @registerVehicleStoreCnpj.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ'**
  String get registerVehicleStoreCnpj;

  /// No description provided for @registerVehicleStoreSocialName.
  ///
  /// In pt, this message translates to:
  /// **'razão social'**
  String get registerVehicleStoreSocialName;

  /// No description provided for @registerVehicleStoreAddress.
  ///
  /// In pt, this message translates to:
  /// **'endereço'**
  String get registerVehicleStoreAddress;

  /// No description provided for @registerVehicleStoreLabel.
  ///
  /// In pt, this message translates to:
  /// **'Loja onde o veículo foi adquirido'**
  String get registerVehicleStoreLabel;

  /// No description provided for @registerVehicleStoreHint.
  ///
  /// In pt, this message translates to:
  /// **'Selecione a loja'**
  String get registerVehicleStoreHint;

  /// No description provided for @registerVehicleStoreSearchHint.
  ///
  /// In pt, this message translates to:
  /// **'Digite o nome ou endereço da loja'**
  String get registerVehicleStoreSearchHint;

  /// No description provided for @registerVehicleStoreNotFound.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma loja encontrada para o filtro informado'**
  String get registerVehicleStoreNotFound;

  /// No description provided for @registerVehicleVehicleTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados do veículo'**
  String get registerVehicleVehicleTitle;

  /// No description provided for @registerVehicleVehicleSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Preencha as informações de identificação do veículo conforme a documentação ou etiqueta do fabricante.'**
  String get registerVehicleVehicleSubtitle;

  /// No description provided for @registerVehicleBatteryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Dados da bateria'**
  String get registerVehicleBatteryTitle;

  /// No description provided for @registerVehicleBatterySubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Informe os dados da bateria instalada no veículo para concluir o registro.'**
  String get registerVehicleBatterySubtitle;

  /// No description provided for @registerVehicleNameTitle.
  ///
  /// In pt, this message translates to:
  /// **'Falta pouco para concluir seu cadastro!'**
  String get registerVehicleNameTitle;

  /// No description provided for @registerVehicleNameSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Informe um nome para o veículo e prossiga para a assinatura dos termos de garantia e responsabilidade.'**
  String get registerVehicleNameSubtitle;

  /// No description provided for @registerVehicleButtonSignTerms.
  ///
  /// In pt, this message translates to:
  /// **'Assinar termos'**
  String get registerVehicleButtonSignTerms;

  /// No description provided for @registerVehicleValidatorEmptyDate.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, informe a data da compra'**
  String get registerVehicleValidatorEmptyDate;

  /// No description provided for @registerVehicleValidatorEmptyCnpj.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, informe o CNPJ da loja'**
  String get registerVehicleValidatorEmptyCnpj;

  /// No description provided for @registerVehicleValidatorInvalidCnpj.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ inválido'**
  String get registerVehicleValidatorInvalidCnpj;

  /// No description provided for @eclubTitle.
  ///
  /// In pt, this message translates to:
  /// **'Clube dos Chefes'**
  String get eclubTitle;

  /// No description provided for @eclubTryAgain.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get eclubTryAgain;

  /// No description provided for @eclubErrorTimeout.
  ///
  /// In pt, this message translates to:
  /// **'O Clube dos Chefes demorou para responder. Tente novamente.'**
  String get eclubErrorTimeout;

  /// No description provided for @eclubErrorGeneric.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o Clube dos Chefes. Tente novamente.'**
  String get eclubErrorGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
