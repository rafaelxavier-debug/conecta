// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get loginTitle => 'Fazer login';

  @override
  String get loginDescription => 'Digite abaixo o seu e-mail e senha';

  @override
  String get loginInputEmail => 'E-mail';

  @override
  String get loginInputPassword => 'Senha';

  @override
  String get loginButtonEnter => 'Entrar';

  @override
  String get loginButtonForgotMyPassword => 'Esqueci minha senha';

  @override
  String get loginCheckBoxKeepConnected => 'Manter logado';

  @override
  String get loginValidatorEmptyEmail => 'Por favor, digite seu e-mail';

  @override
  String get loginValidatorEmptyPassword => 'Por favor, digite sua senha';

  @override
  String get loginValidatorInvalidEmail => 'Digite um e-mail válido';

  @override
  String get loginValidatorInvalidPassword =>
      'A senha deve ter entre 6 e 20 caracteres';

  @override
  String get loginTextDontHaveAnAccount => 'Não tem uma conta?';

  @override
  String get loginLinkCreateAccount => 'Criar conta';

  @override
  String get loginRememberMe => 'Lembrar-me';

  @override
  String get loginBiometricAuthLocalizedReason =>
      'Autentique-se para entrar na sua conta';

  @override
  String get loginBiometricConsentDescription =>
      'Deseja ativar a autenticação biométrica para entrar mais rápido nas próximas vezes?';

  @override
  String get loginBiometricConsentEnable => 'Ativar biometria';

  @override
  String get loginBiometricConsentNotNow => 'Agora não';

  @override
  String get loginBiometricIosLockOut =>
      'Autenticação biométrica desativada. Bloqueie e desbloqueie a tela para reativá-la.';

  @override
  String get loginBiometricIosGoToSettingsButton => 'Ir para ajustes';

  @override
  String get loginBiometricIosGoToSettingsDescription =>
      'A biometria não está configurada. Ative o Touch ID ou Face ID nos ajustes.';

  @override
  String get loginBiometricIosCancelButton => 'Cancelar';

  @override
  String get loginBiometricIosLocalizedFallbackTitle => 'Usar código';

  @override
  String get loginBiometricAndroidBiometricHint => 'Use sua biometria';

  @override
  String get loginBiometricAndroidBiometricNotRecognized =>
      'Não reconhecido. Tente novamente.';

  @override
  String get loginBiometricAndroidBiometricRequiredTitle =>
      'Biometria necessária';

  @override
  String get loginBiometricAndroidBiometricSuccess => 'Autenticado';

  @override
  String get loginBiometricAndroidCancelButton => 'Cancelar';

  @override
  String get loginBiometricAndroidDeviceCredentialsRequiredTitle =>
      'Bloqueio de tela necessário';

  @override
  String get loginBiometricAndroidDeviceCredentialsSetupDescription =>
      'Configure PIN, padrão ou senha no aparelho.';

  @override
  String get loginBiometricAndroidGoToSettingsButton => 'Ir para configurações';

  @override
  String get loginBiometricAndroidGoToSettingsDescription =>
      'A biometria não está configurada. Acesse Configurações > Segurança para ativá-la.';

  @override
  String get loginBiometricAndroidSignInTitle => 'Autenticação necessária';

  @override
  String get loginTextIsNotClient => 'Ainda não é cliente?';

  @override
  String get loginTextRequestQuote => 'Solicite sua cotação';

  @override
  String get registerValidatorEmptyName => 'Por favor, digite seu nome';

  @override
  String get registerValidatorEmptyLastName =>
      'Por favor, digite seu sobrenome';

  @override
  String get registerValidatorEmptyPhone => 'Por favor, digite seu telefone';

  @override
  String get registerValidatorEmptyBirthDate =>
      'Por favor, digite sua data de nascimento';

  @override
  String get registerDescription =>
      'Precisamos de alguns dados para realizar o seu cadastro.';

  @override
  String get registerValidatorInvalidName => 'Digite um nome válido';

  @override
  String get registerValidatorInvalidLastName => 'Digite um sobrenome válido';

  @override
  String get registerValidatorShortName =>
      'O nome deve ter mais de 3 caracteres';

  @override
  String get registerValidatorShortLastName =>
      'O sobrenome deve ter mais de 3 caracteres';

  @override
  String get registerValidatorInvalidPhone => 'Telefone inválido';

  @override
  String get registerValidatorInvalidBirthDate =>
      'Digite uma data de nascimento válida';

  @override
  String get registerValidatorInvalidCPF => 'Digite um CPF válido';

  @override
  String get registerSocialNameDescription =>
      'O nome social é escolhido por pessoas cujo nome civil não reflete sua identidade de gênero conforme direito assegurado pelo Decreto 8727/16.';

  @override
  String get registerSocialNameCheckBox =>
      'Tenho um nome social e desejo usá-lo.';

  @override
  String get registerValidatorEmptyCpf => 'Por favor, digite seu CPF';

  @override
  String get registerValidatorInvalidCpf => 'CPF inválido';

  @override
  String get registerValidatorEmptyGender => 'Por favor, selecione o gênero';

  @override
  String get registerPasswordTitle =>
      'Crie uma senha seguindo os critérios abaixo.';

  @override
  String get registerCivilFirstName => 'Nome civil';

  @override
  String get registerCivilLastName => 'Sobrenome civil';

  @override
  String get registerSocialFirstName => 'Nome social';

  @override
  String get registerCivilFieldHint =>
      'Este campo deve ser preenchido conforme o seu registro civil.';

  @override
  String get registerGenderInfoText =>
      'Para os processos internos do seguro, as opções de gênero disponíveis estão limitadas a \'Feminino\' e \'Masculino\'. Isso ocorre porque os processos e cálculos do seguro, incluindo análises de risco e cumprimento de normativas, dependem dessas categorias binárias específicas, conforme exigido por normas regulamentares. \n\nSabemos que identidade de gênero é muito mais ampla e valorizamos todas as formas de expressão e reconhecimento pessoal.';

  @override
  String get password => 'Senha';

  @override
  String get passwordRepeat => 'Repetir senha';

  @override
  String get passwordValidatorEmpty => 'Informe uma senha';

  @override
  String get passwordValidatorRequirements =>
      'A senha não atende aos requisitos mínimos';

  @override
  String get passwordValidatorConfirmEmpty => 'Confirme sua senha';

  @override
  String get passwordValidatorConfirmMismatch => 'As senhas não coincidem';

  @override
  String get passwordRuleLength => '8 caracteres';

  @override
  String get passwordRuleUppercase => 'Letras maiúsculas';

  @override
  String get passwordRuleLowercase => 'Letras minúsculas';

  @override
  String get passwordRuleNumber => 'Número';

  @override
  String get passwordRuleSpecial => 'Caracteres especiais';

  @override
  String get passwordRecoverTitle => 'Recuperar senha';

  @override
  String get passwordRecoverFormHint => 'Digite seu e-mail cadastrado';

  @override
  String get passwordRecoverButtonSend => 'Enviar';

  @override
  String get passwordRecoverHelperText =>
      'Você receberá um link no e-mail para redefinir sua senha.';

  @override
  String get passwordRecoverSendResetFailure =>
      'Não foi possível enviar o e-mail de redefinição de senha. Tente novamente.';

  @override
  String get passwordRecoverSendResetSuccess =>
      'E-mail de redefinição de senha enviado com sucesso.\nVerifique sua caixa de entrada.';

  @override
  String get passwordResetTitle => 'Redefinir senha';

  @override
  String get passwordResetInputNewPassword => 'Nova senha';

  @override
  String get passwordResetInputConfirmPassword => 'Confirmar sua nova senha';

  @override
  String get passwordResetInputNewPasswordHint => 'Digite sua nova senha';

  @override
  String get passwordResetInputConfirmPasswordHint =>
      'Digite novamente sua nova senha';

  @override
  String get passwordResetButtonSave => 'Salvar senha';

  @override
  String get passwordResetSuccessTitle => 'Senha redefinida com sucesso!';

  @override
  String get passwordResetEmptyConfirmPassword => 'Confirme sua senha';

  @override
  String get passwordResetInvalidPasswordAndConfirmPassword =>
      'As senhas devem ser iguais';

  @override
  String get passwordResetValidationUppercase => 'Insira uma letra maiúscula';

  @override
  String get passwordResetValidationDigit => 'Insira ao menos um número';

  @override
  String get passwordResetValidationSpecialCharacter =>
      'Insira ao menos um caractere especial';

  @override
  String get passwordResetValidationMinLength => 'Insira ao menos 6 caracteres';

  @override
  String get passwordResetValidationEmpty => 'Informe uma senha';

  @override
  String get returnToLogin => 'Voltar para o login';

  @override
  String get equipmentModelsTitle => 'Modelos';

  @override
  String get equipmentModelsEmpty =>
      'Estamos realizando uma atualização no sistema. Em breve, os modelos estarão disponíveis novamente.';

  @override
  String get equipmentModelsSpecifications => 'Especificações';

  @override
  String get equipmentModelsVehicleManual => 'Manual do \nveículo';

  @override
  String get introButtonNext => 'Próximo';

  @override
  String get introButtonSkip => 'Pular';

  @override
  String get introButtonStart => 'Começar';

  @override
  String get introButtonFinish => 'Concluir';

  @override
  String get introButtonEnter => 'Entrar';

  @override
  String get introMainSlide1 => 'Bem vindo à Aride!';

  @override
  String get introMainDescriptionSlide1 =>
      'Aqui você cuida dos seus\n seguros e benefícios em um só lugar, com praticidade e tranquilidade.';

  @override
  String get introMainSlide2 => 'Tudo o que você precisa no\n seu dia a dia';

  @override
  String get introMainSlide2Item1 =>
      'Veja seus contratos, apólices e coberturas em poucos toques.';

  @override
  String get introMainSlide2Item2 =>
      'Acompanhe o status dos seus seguros sem complicação.';

  @override
  String get introMainSlide2Item3 =>
      'Acione nosso atendimento direto pelo app.';

  @override
  String get introMainSlide2Item4 =>
      'Receba notificações e nunca perca um prazo.';

  @override
  String get introMainSlide3 =>
      'Conheça a ARIDE PARK:\nSegurança sempre perto de você!';

  @override
  String get introMainDescriptionSlide3 =>
      'A conveniência de uma assinatura digital com a segurança de uma rede de estacionamentos confiável com';

  @override
  String get introMainDescriptionSlide3_2 => ' CONDIÇÕES DIFERENCIADAS.';

  @override
  String get introMainButtonSlide3 => 'Saiba mais';

  @override
  String get introMainSlide4 => 'Seguros com descontos para quem é Aride';

  @override
  String get introMainSlide4Residential => 'Residencial';

  @override
  String get introMainSlide4Travel => 'Viagem';

  @override
  String get introMainSlide4Gamer => 'Gamer';

  @override
  String get introMainSlide4PortableEquipment => 'Equipamentos\nportáteis';

  @override
  String get introMainSlide4ProfessionalProtection => 'Proteção\nprofissional';

  @override
  String get introMainButtonSlide4 => 'Confira seus descontos aqui';

  @override
  String get introMainSlide5 => 'Aride Club';

  @override
  String get introMainSlide5Descriptio =>
      'Faça parte do Club e proteja seu equipamento de forma inteligente.';

  @override
  String get introMainSlide5Item1 => 'Roubo / furto qualificado';

  @override
  String get introMainSlide5Item2 => 'Queda acidental';

  @override
  String get introMainSlide5Item3 => 'Danos de causas externas ou transporte';

  @override
  String get introMainSlide5Item4 => 'Seguro de acidentes pessoais';

  @override
  String get introMainSlide5Item5 => 'Cobertura para bateria';

  @override
  String get introMainSlide5Item6 => 'Central humanizada 24h';

  @override
  String get introFlavorSlide1Title => 'Bem-vindo ao app MotoChefe.';

  @override
  String get introFlavorSlide1Description =>
      'Descubra todas as soluções de micro mobilidade urbana que a MotoChefe oferece em um só lugar.';

  @override
  String get introFlavorSlide2Title => 'Praticidade no dia a dia';

  @override
  String get introFlavorSlide2YellowTitle => 'Praticidade';

  @override
  String get introFlavorSlide2WhiteTitle => 'no dia a dia';

  @override
  String get introFlavorSlide2Description =>
      'Tenha acesso a todas as informações do seu veículo através de um único app.';

  @override
  String get introFlavorSlide2Warning => 'E muito mais!';

  @override
  String get introFlavorSlide2Item1 => 'Alertas de manutenção preventiva';

  @override
  String get introFlavorSlide2Item2 => 'Histórico de serviços e garantia';

  @override
  String get introFlavorSlide2Item3 => 'Acesso ao seguro e suas coberturas';

  @override
  String get introFlavorSlide3Description =>
      'Explore ofertas e integrações exclusivas, como seguros, clube de vantagens e serviços adicionais.';

  @override
  String get introFlavorSlide3YellowTitle => 'Benefícios';

  @override
  String get introFlavorSlide3WhiteTitle => 'exclusivos pra você';

  @override
  String get introFlavorSlide4Title => 'Vamos começar?';

  @override
  String get introFlavorSlide4Description =>
      'Faça login ou crie sua conta para acessar todas as funcionalidades.';

  @override
  String get introFlavorSlide4YellowTitle => 'Vamos começar?';

  @override
  String get introFlavorSlide4WhiteTitle => 'É rápido e fácil';

  @override
  String get home => 'Início';

  @override
  String get homeServices => 'Serviços';

  @override
  String get homeStores => 'Lojas';

  @override
  String get homeSupport => 'Atendimento';

  @override
  String get homeServicesSchedule => 'Agendar\nserviço';

  @override
  String get homeServicesHistory => 'Histórico de serviços';

  @override
  String get homeServicesInsurance => 'Meus\nProdutos';

  @override
  String get homeServicesTracking => 'Rastreamento';

  @override
  String get homeServicesContract => 'Contrato';

  @override
  String get homeVehicleModels => 'Modelo de veículos';

  @override
  String get homeAssistance24h => 'Assistência 24h';

  @override
  String get homeVehicleHeaderButton => 'Adicionar veículo';

  @override
  String get homeVehicleHeaderDeleteButton => 'Excluir';

  @override
  String get homeVehicleHeaderEditButton => 'Editar';

  @override
  String get homeVehicleHeaderDropDownButton => 'Adicionar veículos';

  @override
  String get vehicleSummaryButtonSafeZone => 'Zona segura';

  @override
  String get vehicleSummarySafeZoneEnabled => 'Zona segura ativada';

  @override
  String get vehicleSummaryButtonHistory => 'Ver histórico';

  @override
  String get vehicleSummaryUnitKm => 'km';

  @override
  String get vehicleSummaryUnitKmh => 'km/h';

  @override
  String get safeZoneTitle => 'Zona segura';

  @override
  String safeZoneAddress(String address) {
    return 'Você está no endereço: $address';
  }

  @override
  String get safeZoneRadiusLabel => 'Selecione o raio de segurança:';

  @override
  String get safeZoneMinimum => 'Mínimo';

  @override
  String get safeZoneMaximum => 'Máximo';

  @override
  String safeZoneMeters(int meters) {
    return '$meters m';
  }

  @override
  String get safeZoneNotificationDescription =>
      'Você receberá notificações quando seu veículo estiver fora da área definida.';

  @override
  String get safeZoneActivate => 'Ativar';

  @override
  String get safeZoneActivating => 'Ativando';

  @override
  String get safeZoneDeactivateTitle => 'Desativar Zona Segura';

  @override
  String get safeZoneDeactivateDescription =>
      'As notificações de monitoramento serão interrompidas até que uma nova zona seja configurada.';

  @override
  String get safeZoneDeactivate => 'Desativar';

  @override
  String get safeZoneDeactivating => 'Desativando';

  @override
  String get safeZoneCancel => 'Cancelar';

  @override
  String get safeZoneActionError =>
      'Não foi possível atualizar a zona segura. Tente novamente.';

  @override
  String get trackingRetryButton => 'Tentar novamente';

  @override
  String get trackingEmptyMessage => 'Sem dados';

  @override
  String get trackingAddressCopied => 'Endereço copiado com sucesso.';

  @override
  String get trackingContactWhatsAppMotochefe => 'whatsapp Motochefe';

  @override
  String get trackingContactCallMotochefe => 'Ligar Motochefe';

  @override
  String get trackingContactCancel => 'Cancelar';

  @override
  String get trackingTitle => 'RASTREAMENTO';

  @override
  String get trackingHistoryTitle => 'HISTÓRICO';

  @override
  String get trackingHistoryVehicle => 'Nome do veículo';

  @override
  String get trackingHistoryToday => 'Hoje';

  @override
  String get trackingHistoryLastThreeDays => 'Últimos 3 dias';

  @override
  String get trackingHistoryPreviousWeek => 'Semana passada';

  @override
  String get trackingHistoryPreviousMonth => 'Último mês';

  @override
  String get trackingHistorySelectDate => 'Selecionar data específica';

  @override
  String get trackingHistoryApply => 'Aplicar';

  @override
  String get trackingHistoryCancel => 'Cancelar';

  @override
  String get trackingHistoryEmpty => 'Sem dados';

  @override
  String get trackingHistoryEmptyTitle => 'Sem posições neste período';

  @override
  String trackingHistoryEmptyDescription(String start, String end) {
    return 'Não há registros deste veículo entre $start e $end. Ele pode ter ficado parado ou desligado no intervalo.';
  }

  @override
  String get trackingHistoryErrorTitle => 'Não foi possível carregar';

  @override
  String get trackingHistoryErrorDescription =>
      'Verifique sua conexão e tente novamente.';

  @override
  String get trackingHistoryAddressLoading => 'Carregando...';

  @override
  String trackingHistorySpeed(int speed) {
    return '$speed km/h';
  }

  @override
  String trackingHistoryDateRange(String start, String end) {
    return '$start - $end';
  }

  @override
  String get homeVehicleHeaderEmptyMessage =>
      'Adicione seu(s) veículo(s) para ter uma experiência completa e personalizada.';

  @override
  String get homeVehicleHeaderNoVehicle => 'Nenhum veículo cadastrado';

  @override
  String get myVehiclesTitle => 'Meus veículos';

  @override
  String get myVehiclesSubtitle =>
      'Selecione um veículo para acessar os dados e funcionalidades vinculados a ele.';

  @override
  String get myVehiclesChangeButton => 'Trocar veículo';

  @override
  String get myVehiclesAddVehicleButton => 'Adicionar novo veículo';

  @override
  String get homeNoVehicleForContracts =>
      'Adicione um veículo para acessar os contratos.';

  @override
  String homeVehicleHeaderNextReviewMessage(String date) {
    return 'Agende a sua próxima revisão até o dia $date';
  }

  @override
  String vehicleDeleteDialogDescription(String vehicleName) {
    return 'Você está prestes a excluir o veículo “$vehicleName”.\nEssa ação também irá remover todos os contratos associados a ele e não poderá ser desfeita.';
  }

  @override
  String get vehicleDeleteDialogDeleteButton => 'Excluir';

  @override
  String get vehicleDeleteDialogCancelButton => 'Cancelar';

  @override
  String get drawerHome => 'Início';

  @override
  String get drawerBenefits => 'Benefícios';

  @override
  String get drawerAridePark => 'Aride Park';

  @override
  String get drawerModels => 'Modelos';

  @override
  String get drawerStores => 'Lojas';

  @override
  String get drawerMyVehicle => 'Meu veículo';

  @override
  String get drawerMyContracts => 'Meus contratos';

  @override
  String get drawerRegisterVehicle => 'Registrar veículo';

  @override
  String get drawerScheduleService => 'Agendar serviço';

  @override
  String get drawerSupport => 'Atendimento';

  @override
  String get drawerMyProfile => 'Meu perfil';

  @override
  String get drawerLoginToSeeContracts =>
      'Faça login para ver seus contratos e gerenciar veículos.';

  @override
  String get drawerLogoutFromApp => 'Sair do app';

  @override
  String get drawerHelloVisitor => 'Olá, Visitante!';

  @override
  String get drawerHelloClient => 'Olá, Cliente!';

  @override
  String get drawerClient => 'Cliente';

  @override
  String get drawerErrorLogout => 'Erro ao sair. Tente novamente.';

  @override
  String get drawerButtonEnterOrRegister => 'Entrar ou cadastrar';

  @override
  String get storePageFindAStore => 'Encontre uma loja';

  @override
  String get storePageNoStoreRegistred =>
      'Estamos realizando uma atualização no sistema. Em breve, todas as lojas estarão disponíveis novamente.';

  @override
  String get storeCardTraceRoute => 'Traçar rota';

  @override
  String get storeCardOpenMap => 'Ver no mapa';

  @override
  String storeWhatsAppMessage(String appName) {
    return 'Olá! 😊 Aqui é o atendimento da $appName. Me conta, como posso te ajudar hoje?';
  }

  @override
  String get navigationDialogChooseApp =>
      'Escolha o app de navegação para iniciar sua rota.';

  @override
  String get navigationDialogOpenGoogleMaps => 'Abrir no Google Maps';

  @override
  String get navigationDialogOpenWaze => 'Abrir no Waze';

  @override
  String get navigationDialogOpenAppleMaps => 'Maps';

  @override
  String get searchBarCityDistrictPostalCode => 'Cidade, bairro ou CEP';

  @override
  String get supportDescription =>
      'Nossa equipe está pronta para fornecer suporte e orientação sempre que você precisar.';

  @override
  String get falaMotochefePrefix => 'Seu ';

  @override
  String get falaMotochefeDirectChannel => 'canal direto';

  @override
  String get falaMotochefeMiddle => ' com a ';

  @override
  String get falaMotochefeBrand => 'MotoChefe';

  @override
  String get falaMotochefeSuffix => ' pelo ';

  @override
  String get falaMotochefeApp => 'app.';

  @override
  String get falaMotochefeCta => 'Entrar em contato agora';

  @override
  String get falaMotochefeTopicService => 'ATENDIMENTO';

  @override
  String get falaMotochefeTopicSuggestions => 'SUGESTÕES';

  @override
  String get falaMotochefeTopicComplaints => 'RECLAMAÇÕES';

  @override
  String get falaMotochefeTopicPraise => 'ELOGIOS';

  @override
  String supportWhatsAppMessage(String appName) {
    return 'Olá! 👋 Estou entrando em contato pelo app $appName. Preciso de ajuda com um atendimento.';
  }

  @override
  String get supportEmpty => 'Nenhum contato cadastrado.';

  @override
  String get errorSessionExpired => 'Sessão expirada.';

  @override
  String get errorUnexpected => 'Ocorreu um erro inesperado. Tente novamente.';

  @override
  String get arideParkDescription =>
      'Aride Park é um benefício exclusivo para assinantes do Clube Motochefe que oferece o primeiro período totalmente gratuito em todas as unidades Safety Park.';

  @override
  String get safetyMessage => 'Segurança sempre perto de você';

  @override
  String get exclusivePartnership =>
      'Parceria exclusiva com a rede Safety Park.';

  @override
  String get howToUseTitle => 'Como usar a Aride Park';

  @override
  String get howToUseStep1 => 'Chegue na Safety Park';

  @override
  String get howToUseStep2 => 'Diga que é do Clube MotoChefe';

  @override
  String get howToUseStep3 => 'Informe sua Placa Virtual';

  @override
  String get howToUseStep4 => 'Estacione nos locais indicados';

  @override
  String get howToUseStep5 => 'Tranque o veículo com cadeado';

  @override
  String get howToUseStep6 => 'Aproveite o seu benefício.';

  @override
  String get joinClubMessage =>
      'Associe-se ao nosso clube e aproveite esse e muitos outros benefícios que preparamos pra você.';

  @override
  String get notClientQuestion => 'Ainda não é cliente?';

  @override
  String get clickHere => 'Clique aqui';

  @override
  String get termsDisclaimer =>
      'A Safety Park disponibiliza as vagas conforme as condições informadas. A Aride oferece o benefício, sem responsabilidade por danos ou furtos fora do termo. Ao utilizar, você concorda com as condições do benefício.';

  @override
  String get seeNearbyUnits => 'Ver unidades próximas';

  @override
  String get seeVirtualPlate => 'Ver minha placa virtual';

  @override
  String get seeMore => 'Ver mais';

  @override
  String get seeLess => 'Ver menos';

  @override
  String get useVirtualPlate =>
      'Use sua placa virtual para utilizar o benefício Aride Park.';

  @override
  String get virtualPlate => 'Placa virtual';

  @override
  String get virtualPlateInfo =>
      'A Placa Virtual é usada para que o seu equipamento seja habilitado a usar o Aride Park nos estacionamentos do Safety Park. Informe na entrada e aproveite o benefício exclusivo.';

  @override
  String get nearbySafetyUnits => 'Unidades próximas Safety Park';

  @override
  String get noActiveContractMessage =>
      'Você ainda não possui um contrato ativo? Conheça nossos serviços e aproveite o benefício da Aride Park e muito mais.';

  @override
  String get becomeClient => 'Quero ser cliente';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsEmpty =>
      'Você ainda não possui notificações. Continue explorando o app e conheça nossos produtos e benefícios!';

  @override
  String get notificationsDescriptionActive =>
      'Ative as notificações para receber atualizações importantes sobre seus pedidos, status, alertas de segurança e novidades.';

  @override
  String get notificationsActive => 'Ativar';

  @override
  String get notificationsNotNow => 'Agora não';

  @override
  String get selectVehicleToViewContracts =>
      'Selecione um veículo para visualizar os contratos vinculados a ele.';

  @override
  String get associateVehicleToClub =>
      'Associe seu veículo ao nosso clube e aproveite os benefícios da Aride Park e muito mais.';

  @override
  String get yourVehicle => 'Seu veículo';

  @override
  String get noVirtualPlate => 'ainda não possui uma placa virtual.';

  @override
  String get wantVirtualPlate => 'Quero ter uma placa virtual';

  @override
  String get knowAridePark => 'Conheça a Aride Park';

  @override
  String get vehicleModel => 'Modelo';

  @override
  String get chassis => 'Chassi';

  @override
  String get color => 'Cor';

  @override
  String get warranty => 'Garantia';

  @override
  String get nextService => 'Próxima revisão';

  @override
  String get noActiveContract =>
      'Você ainda não tem um contrato ativo. Conheça nossos serviços e aproveite nossos benefícios.';

  @override
  String get contractDetails => 'Detalhes do contrato';

  @override
  String get name => 'Nome';

  @override
  String get phone => 'Telefone';

  @override
  String get cpf => 'CPF';

  @override
  String get gender => 'Gênero';

  @override
  String get lastName => 'Sobrenome';

  @override
  String get birthDate => 'Data de nascimento';

  @override
  String get register => 'Cadastrar';

  @override
  String get genderMale => 'Masculino';

  @override
  String get genderFemale => 'Feminino';

  @override
  String get enable => 'Ativo';

  @override
  String get disabled => 'Desativado';

  @override
  String get contracts => 'Contratos';

  @override
  String get contract => 'Contrato';

  @override
  String get contractButtonViewDetails => 'Ver detalhes';

  @override
  String get contractLabeluntil => 'até';

  @override
  String get contractButtonTextUnderstood => 'Ok, entendi';

  @override
  String get contractItemPayments => 'Pagamentos';

  @override
  String get contractItemCoverages => 'Coberturas';

  @override
  String get contractItemEmergencyContact => 'Contato de emergência';

  @override
  String get contractLabelValidity => 'Vigência';

  @override
  String get contractLabelVehicleName => 'Nome do veículo';

  @override
  String get contractLabelnoItems => 'Não possui';

  @override
  String get contractLabelnoName => 'Sem nome';

  @override
  String get registerVehicleTitle => 'Cadastrar veículo';

  @override
  String get registerVehicleDescription =>
      'Cadastre seu veículo para ter uma experiência\ncompleta e personalizada.';

  @override
  String get registerVehicleInputType => 'Tipo';

  @override
  String get registerVehicleInputModel => 'Modelo';

  @override
  String get registerVehicleInputColor => 'Cor';

  @override
  String get registerVehicleInputSerialNumber => 'Número de série';

  @override
  String get registerVehicleInputChassi => 'Chassi';

  @override
  String get registerVehicleInputYearOfManufacture => 'Ano de fabricação';

  @override
  String get registerVehicleInputValue => 'Valor';

  @override
  String get registerVehicleInputBatteryModel => 'Modelo da bateria';

  @override
  String get registerVehicleInputBatterySerialNumber =>
      'Número de série da bateria';

  @override
  String get registerVehicleInputName => 'Dê um nome para o seu veículo';

  @override
  String get registerVehicleHintName => 'Nome do veículo';

  @override
  String get registerVehicleHintValue => 'R\$';

  @override
  String get registerVehicleTypeBicycle => 'Bicicleta';

  @override
  String get registerVehicleTypeEBike => 'E-bike';

  @override
  String get registerVehicleTypeSelfPropelled => 'Autopropelido';

  @override
  String get registerVehicleTypeMoped => 'Ciclomotor';

  @override
  String get registerVehicleValidatorEmptyType => 'Por favor, escolha o tipo';

  @override
  String get registerVehicleValidatorEmptyModel =>
      'Por favor, escolha o modelo';

  @override
  String get registerVehicleValidatorEmptyColor => 'Por favor, escolha a cor';

  @override
  String get registerVehicleValidatorEmptyYearOfManufacture =>
      'Por favor, escolha o ano de fabricação';

  @override
  String get registerVehicleValidatorEmptySerialNumber =>
      'Por favor, digite o número de série';

  @override
  String get registerVehicleValidatorEmptyChassi =>
      'Por favor, digite o chassi';

  @override
  String get registerVehicleValidatorEmptyBatteryModel =>
      'Por favor, digite o modelo da bateria';

  @override
  String get registerVehicleValidatorEmptyBatterySerialNumber =>
      'Por favor, digite o nNúmero de série da bateria';

  @override
  String get registerVehicleValidatorEmptyName => 'Por favor, digite o nome';

  @override
  String get registerVehicleValidatorEmptyValue => 'Por favor, digite o valor';

  @override
  String get registerVehicleButtonNext => 'Próximo';

  @override
  String get registerVehicleButtonRegister => 'Cadastrar';

  @override
  String get registerVehicleToastSuccess => 'Veículo cadastrado com sucesso';

  @override
  String get registerVehicleToastCameraPermissionDenied =>
      'Permissão de câmera negada. Habilite nas configurações do dispositivo.';

  @override
  String get registerVehicleToastInvoiceOcrFailed =>
      'Não conseguimos ler sua nota. Preencha os dados manualmente.';

  @override
  String get registerVehicleToastConvertError =>
      'Não foi possível cadastrar o veículo com os dados informados';

  @override
  String get registerVehicleTermsTitle =>
      'Antes de seguir, pedimos que você leia e aceite os termos';

  @override
  String get registerVehicleAcceptTermsLink =>
      'Antes de seguir, pedimos que você leia e aceite o ';

  @override
  String get registerVehicleTermsDescription =>
      'Para continuar, é necessário aceitar os termos obrigatórios abaixo';

  @override
  String get registerVehicleTermsViewTerm => 'Ver termo';

  @override
  String get registerVehicleTermsMandatory => 'OBRIGATÓRIO';

  @override
  String get registerVehicleTermsLoadError =>
      'Ocorreu um erro ao carregar os termos.';

  @override
  String get registerVehicleValidatorMandatoryTerms =>
      'Aceite todos os termos obrigatórios para continuar';

  @override
  String get registerVehicleTermDetailsButtonAccept => 'ACEITAR';

  @override
  String get termsOfUseTitle => 'Termos de uso';

  @override
  String get termsOfUseDescription =>
      'Antes de seguir, pedimos que você leia e aceite nosso Termos de Uso.';

  @override
  String get termsOfUseButtonAccept => 'Aceitar e continuar';

  @override
  String get termsError => 'Ocorreu um erro ao carregar os termos.';

  @override
  String get updateVehicleTitle => 'Editar dados do veículo';

  @override
  String get updateVehicleDescription => 'Confirme os dados do seu veículo';

  @override
  String get updateVehicleButtonUpdate => 'Atualizar dados do veículo';

  @override
  String get updateVehicleToastSuccess => 'Veículo atualizado com sucesso';

  @override
  String get updateVehicleToastConvertError =>
      'Não foi possível atualizar o veículo com os dados informados';

  @override
  String get coverageVehicleNameLabel => 'Nome do veículo';

  @override
  String get coverageVehicleModelLabel => 'Modelo';

  @override
  String get coverageVehicleChassisLabel => 'Chassi';

  @override
  String get coverageVehicleColorLabel => 'Cor';

  @override
  String get coverageVehicleWarrantyLabel => 'Garantia';

  @override
  String coverageContractLabel(String contract) {
    return 'Contrato: $contract';
  }

  @override
  String get coverageContractStatusActive => 'ATIVO';

  @override
  String get coverageContractStatusInactive => 'INATIVO';

  @override
  String coverageValidityLabel(String period) {
    return 'Vigência: $period';
  }

  @override
  String coverageNextReviewLabel(String date) {
    return 'Próx. revisão: $date';
  }

  @override
  String get coverageProductsSectionTitle =>
      'Veja aqui todos os produtos e suas coberturas';

  @override
  String get coverageIncludedSectionTitle => 'O que está incluído';

  @override
  String get coverageClubDefaultTitle => 'Clube';

  @override
  String get paymentsLabelCredit => 'Crédito';

  @override
  String get paymentsLabelExchange => 'Trocar';

  @override
  String get paymentsLabelCancelInfo =>
      'Você poderá cancelar sua assinatura a qualquer momento através do nosso canal de atendimento.';

  @override
  String get paymentsButtonLearnMore => 'saiba mais';

  @override
  String get paymentsLabelPendingInstallment => 'Parcela pendente';

  @override
  String get paymentsLabelProcessingNotConfirmed =>
      'O processamento do pagamento ainda não foi confirmado pela administradora do cartão.';

  @override
  String get paymentsLabelOperatorInternalReasons =>
      'Essa situação pode ocorrer por motivos internos da operadora.';

  @override
  String get paymentsLabelSuggestContactCardCenter =>
      'Sugerimos entrar em contato com a central do seu cartão para verificar a liberação da cobrança.';

  @override
  String get paymentsLabelUnprocessedInstallment => 'Parcela não processada';

  @override
  String get paymentsLabelChargeFailed =>
      'Não conseguimos realizar a cobrança da parcela do seguro no seu cartão de crédito.';

  @override
  String get paymentsLabelDebitNotConcluded =>
      'A parcela que estava programada para débito não foi concluída, gerando uma pendência financeira.';

  @override
  String get paymentsLabelManualPaymentRequired =>
      'Para manter seu contrato ativo e garantir que sua cobertura não seja interrompida, essa parcela precisa ser quitada manualmente.';

  @override
  String get paymentsLabelImportant => 'Importante:';

  @override
  String get paymentsLabelCannotTransferOpenInstallment =>
      'Não é possível transferir esta parcela em aberto para o cartão de crédito.';

  @override
  String get paymentsLabelUpdateCardForNextCharges =>
      'Para as próximas parcelas, atualize os dados do seu cartão de crédito, ou faça uma troca para um novo cartão, assim as próximas cobranças voltam a ocorrer normalmente no cartão.';

  @override
  String get paymentsButtonUnderstandIssue => 'Entenda o problema';

  @override
  String get paymentsButtonPayPix => 'Pagar via pix';

  @override
  String get paymentsLabelNeedHelp => 'Preciso de ajuda';

  @override
  String get paymentsLabelDueDate => 'Vencimento em';

  @override
  String get paymentsLabelMonthlyAmount => 'Valor mensal de';

  @override
  String get paymentsLabelInvoice => 'Parcela';

  @override
  String get paymentsButtonSeeDetails => 'Ver detalhes';

  @override
  String get paymentsLabelWhatHappened => 'O que aconteceu:';

  @override
  String get paymentsLabelDebitNotConcludedInfo =>
      'A parcela que estava programada para débito não foi concluída, gerando uma pendência financeira.';

  @override
  String get paymentsLabelManualPaymentReminder =>
      'Para manter seu contrato ativo e garantir que sua cobertura não seja interrompida, essa parcela precisa ser quitada manualmente.';

  @override
  String get paymentsLabelHowToRegularize => 'Como regularizar:';

  @override
  String get paymentsLabelImmediatePixPayment =>
      'Faça a regularização imediata do pagamento via PIX.';

  @override
  String get paymentsLabelOperationalRequirement =>
      'Esse procedimento atende uma exigência operacional tanto da Seguradora parceira quanto da instituição financeira responsável pelas cobranças, e visa garantir que o seguro permaneça válido sem lacunas de cobertura.';

  @override
  String get paymentsLabelCannotTransferOpenInstallmentDetailed =>
      'Por exigência da Seguradora e da instituição financeira, não é possível transferir essa parcela em aberto para o cartão.';

  @override
  String get paymentsLabelNextChargesOnCard =>
      'As próximas parcelas voltam a ser cobradas diretamente no cartão de crédito atualizado.';

  @override
  String get paymentsLabelAvoidCancellationPix =>
      'Para evitar o cancelamento do seu seguro, verifique com a operadora do seu cartão o motivo da pendência e realize a regularização do pagamento via PIX.';

  @override
  String get paymentsLabelWeAreHereToHelp =>
      'Estamos aqui para te ajudar. Se precisar de suporte, nossa equipe está a disposição para garantir que sua cobertura continue ativa.';

  @override
  String get paymentsLabelWeUnderstandSituation =>
      'Entendemos que situações como essa podem gerar desconforto, e por isso reforçamos nosso compromisso de transparência e apoio em todo o processo.';

  @override
  String get paymentsLabelPixCodeCopied => 'Você copiou o código pix';

  @override
  String get paymentsLabelcreditCardToastAddSuccess =>
      'Cartão adicionado com sucesso';

  @override
  String get creditCardLabelSetDefaultError =>
      'Erro ao definir cartão como principal';

  @override
  String get creditCardLabelSetDefaultSuccess =>
      'Cartão definido como principal com sucesso';

  @override
  String get creditCardLabelChangedCardSuccess => 'Cartão alterado com sucesso';

  @override
  String get creditCardLabelChangeError => 'Erro ao alterar cartão';

  @override
  String get creditCardLabelChangeCard => 'Trocar cartão';

  @override
  String get creditCardLabelExpiresOn => 'Expira em';

  @override
  String get creditCardLabelCardNumber => 'Número do cartão';

  @override
  String get creditCardLabelCardName => 'Nome do cartão';

  @override
  String get creditCardLabelAddNewCard => 'Adicionar novo cartão';

  @override
  String get creditCardLabelValidity => 'Validade';

  @override
  String get creditCardLabelCards => 'Cartões';

  @override
  String get creditCardLabelMakePrimary => 'Tornar cartão principal';

  @override
  String get creditCardLabelDelete => 'Excluir';

  @override
  String get creditCardLabelDeleteConfirmation =>
      'Esse cartão será excluído da sua conta. Deseja continuar?';

  @override
  String get creditCardButtonCancel => 'Cancelar';

  @override
  String get creditCardButtonDeleteCard => 'Excluir cartão';

  @override
  String get creditCardLabelFillCardNumber => 'Preencha o número do cartão';

  @override
  String get creditCardLabelFillCardName => 'Preencha o nome do cartão';

  @override
  String get creditCardLabelFillCvv => 'Preencha o CVV';

  @override
  String get creditCardLabelFillExpiryDate =>
      'Preencha a data de validade do cartão';

  @override
  String get creditCardButtonAdd => 'Adicionar';

  @override
  String get creditCardInvalidDate => 'Data inválida';

  @override
  String get creditCardLabelDeleted => 'Cartão excluído';

  @override
  String get creditCardLabelDeleteError => 'Erro ao excluir cartão';

  @override
  String get creditCardLabelAdded => 'Cartão adicionado';

  @override
  String get creditCardLabelAddError => 'Erro ao adicionar cartão';

  @override
  String get creditCardAddressValidatorFillStreet => 'Preencha o campo rua';

  @override
  String get creditCardAddressValidatorInvalidStreet => 'Insira uma rua válida';

  @override
  String get creditCardAddressValidatorShortStreet =>
      'A rua deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorFillNumber => 'Preencha o campo número';

  @override
  String get creditCardAddressValidatorInvalidNumber =>
      'Insira um número válido';

  @override
  String get creditCardAddressValidatorShortNumber =>
      'O número deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorFillZipCode => 'Preencha o campo CEP';

  @override
  String get creditCardAddressValidatorInvalidZipCode => 'Insira um CEP válido';

  @override
  String get creditCardAddressValidatorShortZipCode =>
      'O CEP deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorFillCity => 'Preencha o campo cidade';

  @override
  String get creditCardAddressValidatorInvalidCity =>
      'Insira uma cidade válida';

  @override
  String get creditCardAddressValidatorShortCity =>
      'A cidade deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorFillUF => 'Preencha o campo UF';

  @override
  String get creditCardAddressValidatorInvalidUF => 'Insira uma UF válida';

  @override
  String get creditCardAddressValidatorShortUF =>
      'A UF deve ter mais de 2 caracteres';

  @override
  String get creditCardAddressValidatorFillCountry => 'Preencha o campo país';

  @override
  String get creditCardAddressValidatorInvalidCountry =>
      'Insira um país válido';

  @override
  String get creditCardAddressValidatorShortCountry =>
      'O país deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorInvalidStreetName =>
      'Insira um nome de rua válido';

  @override
  String get creditCardAddressValidatorShortStreetName =>
      'O nome da rua deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressValidatorFillNeighborhood =>
      'Preencha o campo bairro';

  @override
  String get creditCardAddressValidatorInvalidNeighborhood =>
      'Insira um bairro válido';

  @override
  String get creditCardAddressValidatorShortNeighborhood =>
      'O bairro deve ter mais de 3 caracteres';

  @override
  String get creditCardAddressLabelStreet => 'Rua';

  @override
  String get creditCardAddressLabelNumber => 'Número';

  @override
  String get creditCardAddressLabelComplement => 'Complemento';

  @override
  String get creditCardAddressLabelZipCode => 'CEP';

  @override
  String get creditCardAddressLabelCity => 'Cidade';

  @override
  String get creditCardAddressLabelUF => 'UF';

  @override
  String get creditCardAddressLabelNeighborhood => 'Bairro';

  @override
  String get creditCardLabelTaxAddress => 'Endereço fiscal';

  @override
  String get creditCardLabelUseTaxAddress =>
      'Usar o endereço do contrato para emissão da nota fiscal';

  @override
  String benefitsUseCoupon(String coupon) {
    return 'Use o cupom: $coupon';
  }

  @override
  String get benefitsButtonWantSave => 'Quero economizar';

  @override
  String get benefitsDescription =>
      'Aproveite os benefícios disponíveis para você e economize no que importa.';

  @override
  String get benefitsTextToYou => 'Para você';

  @override
  String get benefitsTextOff => 'OFF';

  @override
  String get defaultComingSoon => 'Em breve';

  @override
  String get searchBarModel => 'Buscar modelo';

  @override
  String get searchForNearbyStore => 'Buscar loja mais próxima';

  @override
  String get assistanceSupport24h => 'Central de atendimento ao cliente 24h';

  @override
  String get assistanceButtonCall => 'Ligar';

  @override
  String get assistanceButtonCancel => 'Cancelar';

  @override
  String get ariIA => 'Ari IA';

  @override
  String get scheduleServiceTitle => 'Agendar serviço';

  @override
  String get scheduleServiceShortcutHistory => 'Histórico';

  @override
  String get scheduleServiceHistoryEmpty =>
      'Você ainda não tem serviços concluídos.';

  @override
  String get scheduleServiceHistoryDone => 'Concluído';

  @override
  String get scheduleServiceHistoryAppointmentLabel => 'Agendamento';

  @override
  String get scheduleServiceHistoryOrderLabel => 'Ordem de serviço';

  @override
  String get scheduleServiceOrderDetailsTitle => 'Detalhes do serviço';

  @override
  String get scheduleServiceOrderDetailsProblem => 'Problema relatado';

  @override
  String get scheduleServiceOrderDetailsDiagnosis => 'Diagnóstico';

  @override
  String get scheduleServiceOrderDetailsItems => 'Serviços e peças';

  @override
  String get scheduleServiceOrderDetailsChecklist => 'Inspeção';

  @override
  String get scheduleServiceOrderDetailsTotal => 'Total';

  @override
  String get scheduleServiceShortcutSupport => 'Suporte';

  @override
  String get scheduleServiceShortcutAppointments => 'Agendamentos';

  @override
  String get scheduleServiceShortcutOpenOrders => 'Em andamento';

  @override
  String get scheduleServiceAppointmentsTitle => 'Meus agendamentos';

  @override
  String get scheduleServiceAppointmentsEmpty =>
      'Você ainda não tem agendamentos em aberto.';

  @override
  String get scheduleServiceOpenOrdersTitle => 'Serviços em andamento';

  @override
  String get scheduleServiceOpenOrdersEmpty =>
      'Nenhum serviço em andamento agora.';

  @override
  String get scheduleServiceStatusInProgress => 'Em andamento';

  @override
  String get scheduleServiceAppointmentStatusPending => 'Aguardando';

  @override
  String get scheduleServiceAppointmentStatusConfirmed => 'Confirmado';

  @override
  String get scheduleServiceAppointmentStatusCanceled => 'Cancelado';

  @override
  String get scheduleServiceAppointmentStatusReschedule => 'Novo horário';

  @override
  String get scheduleServiceAppointmentCancel => 'Cancelar agendamento';

  @override
  String get scheduleServiceAppointmentCancelTitle => 'Cancelar agendamento?';

  @override
  String get scheduleServiceAppointmentCancelMessage =>
      'A loja vai ser avisada. Você pode agendar de novo quando quiser.';

  @override
  String get scheduleServiceAppointmentCancelConfirm => 'Cancelar';

  @override
  String get scheduleServiceAppointmentKeep => 'Voltar';

  @override
  String get scheduleServiceRescheduleTitle => 'A loja propôs um novo horário';

  @override
  String get scheduleServiceRescheduleAccept => 'Aceitar';

  @override
  String get scheduleServiceRescheduleRefuse => 'Recusar';

  @override
  String get scheduleServiceShortcutQuotes => 'Orçamentos';

  @override
  String get scheduleServiceNextRevisionTitle => 'Próxima revisão sugerida';

  @override
  String get scheduleServiceStoreServicesTitle => 'Serviços desta loja';

  @override
  String get scheduleServiceStoreServicesFrom => 'a partir de';

  @override
  String get scheduleServiceQuotesTitle => 'Meus orçamentos';

  @override
  String get scheduleServiceQuotesEmpty => 'Você não tem orçamentos por aqui.';

  @override
  String get scheduleServiceQuoteDetailsTitle => 'Orçamento';

  @override
  String get scheduleServiceQuoteStatusWaiting => 'Aguardando você';

  @override
  String get scheduleServiceQuoteStatusApproved => 'Aprovado';

  @override
  String get scheduleServiceQuoteStatusRefused => 'Recusado';

  @override
  String get scheduleServiceQuoteMechanicNotes => 'Observação da oficina';

  @override
  String get scheduleServiceQuoteClientNotes => 'Sua observação';

  @override
  String get scheduleServiceQuoteItems => 'Itens do orçamento';

  @override
  String get scheduleServiceQuoteItemsHint =>
      'Desmarque o que você não quer fazer agora.';

  @override
  String get scheduleServiceQuoteMedia => 'Vídeo e fotos';

  @override
  String get scheduleServiceQuoteMediaVideo => 'Vídeo da oficina';

  @override
  String get scheduleServiceQuoteMediaPhoto => 'Foto da oficina';

  @override
  String get scheduleServiceQuoteMediaOpen => 'Abrir';

  @override
  String get scheduleServiceQuoteTotal => 'Total aprovado';

  @override
  String get scheduleServiceQuoteApprove => 'Aprovar e assinar';

  @override
  String get scheduleServiceQuoteRefuse => 'Recusar';

  @override
  String get scheduleServiceQuoteRefuseTitle => 'Recusar orçamento?';

  @override
  String get scheduleServiceQuoteRefuseHint =>
      'Conte para a oficina o motivo. Isso ajuda a refazer o orçamento.';

  @override
  String get scheduleServiceQuoteRefuseConfirm => 'Enviar recusa';

  @override
  String get scheduleServiceQuoteEmptySelection =>
      'Marque ao menos um item para aprovar, ou recuse o orçamento.';

  @override
  String get scheduleServiceQuoteApproved =>
      'Orçamento aprovado. A oficina vai abrir a ordem de serviço.';

  @override
  String get scheduleServiceQuoteRefused => 'Recusa enviada para a oficina.';

  @override
  String get signatureDialogTitle => 'Assinar a aprovação';

  @override
  String get signatureDialogHint => 'Assine com o dedo no quadro abaixo.';

  @override
  String get signatureDialogClear => 'Limpar';

  @override
  String get signatureDialogCancel => 'Cancelar';

  @override
  String get signatureDialogConfirm => 'Confirmar';

  @override
  String get scheduleServiceButtonNext => 'Próximo';

  @override
  String get scheduleServiceEmpty =>
      'Nenhum tipo de serviço disponível no momento.';

  @override
  String get scheduleServiceDetailsTitle => 'Detalhes do Serviço';

  @override
  String get scheduleServiceCalendarTitle => 'Agendar serviço';

  @override
  String get scheduleServiceDefaultName => 'Serviço';

  @override
  String get scheduleServiceCalendarDescription =>
      'Escolha o local e a data mais convenientes para realizar seu atendimento.';

  @override
  String get scheduleServiceCalendarLocal => 'Local';

  @override
  String get scheduleServiceCalendarSelectStore =>
      'Oficinas e pontos parceiros';

  @override
  String get scheduleServiceCalendarAvailableSlots => 'Horários disponíveis';

  @override
  String get scheduleServiceCalendarNoSlots =>
      'Nenhum horário disponível para esta data.';

  @override
  String get scheduleServiceCalendarBook => 'Agendar';

  @override
  String get scheduleServiceCalendarRequestButton => 'Solicitar agendamento';

  @override
  String get scheduleServiceStoreTitle => 'Lojas disponíveis';

  @override
  String get scheduleServiceStoreEmpty => 'Nenhuma loja disponível no momento.';

  @override
  String get scheduleServiceStoreSelect => 'Selecionar';

  @override
  String get scheduleServiceStoreHint =>
      'Toque na oficina onde você deseja agendar.';

  @override
  String get scheduleServiceStoreCardSelect => 'Selecionar esta oficina';

  @override
  String get scheduleServiceStoreCardSelected => 'Oficina selecionada';

  @override
  String get scheduleServiceSummaryWhatsappField => 'Seu WhatsApp para contato';

  @override
  String get scheduleServiceSummaryWhatsappSubtitle =>
      'No número informado acima';

  @override
  String get scheduleServiceSummaryWhatsappRequired =>
      'Informe seu WhatsApp para continuar';

  @override
  String get scheduleServiceDetailsLabelVehicle => 'Veículo';

  @override
  String get scheduleServiceDetailsHintVehicle => 'Nome do veículo';

  @override
  String get scheduleServiceDetailsLabelKm => 'Km';

  @override
  String get scheduleServiceDetailsLabelObservations => 'Observações';

  @override
  String get scheduleServiceDetailsHintObservations =>
      'Escreva aqui observações ou necessidades especiais do seu veículo.';

  @override
  String get calendarMonthJanuary => 'janeiro';

  @override
  String get calendarMonthFebruary => 'fevereiro';

  @override
  String get calendarMonthMarch => 'março';

  @override
  String get calendarMonthApril => 'abril';

  @override
  String get calendarMonthMay => 'maio';

  @override
  String get calendarMonthJune => 'junho';

  @override
  String get calendarMonthJuly => 'julho';

  @override
  String get calendarMonthAugust => 'agosto';

  @override
  String get calendarMonthSeptember => 'setembro';

  @override
  String get calendarMonthOctober => 'outubro';

  @override
  String get calendarMonthNovember => 'novembro';

  @override
  String get calendarMonthDecember => 'dezembro';

  @override
  String get calendarWeekDayMon => 'seg.';

  @override
  String get calendarWeekDayTue => 'ter.';

  @override
  String get calendarWeekDayWed => 'qua.';

  @override
  String get calendarWeekDayThu => 'qui.';

  @override
  String get calendarWeekDayFri => 'sex.';

  @override
  String get calendarWeekDaySat => 'sáb.';

  @override
  String get calendarWeekDaySun => 'dom.';

  @override
  String get scheduleServiceSummaryTitle => 'Resumo da solicitação';

  @override
  String get scheduleServiceSummaryHeading =>
      'Revise sua solicitação de agendamento';

  @override
  String scheduleServiceSummaryService(String name) {
    return 'Serviço: $name';
  }

  @override
  String scheduleServiceSummaryLabelDate(String date) {
    return 'Data: $date';
  }

  @override
  String scheduleServiceSummaryLabelTime(String time) {
    return 'Horário: $time';
  }

  @override
  String scheduleServiceSummaryLabelAddress(String address) {
    return 'Endereço: $address';
  }

  @override
  String get scheduleServiceSummaryConfirmationTitle =>
      'Como você prefere receber a confirmação da loja?';

  @override
  String get scheduleServiceSummaryWhatsapp => 'WhatsApp';

  @override
  String get scheduleServiceSummaryEmail => 'E-mail';

  @override
  String get scheduleServiceSummaryNoteText =>
      'A loja entrará em contato pelo canal escolhido para confirmar o agendamento. O retorno pode levar até 24h.';

  @override
  String get scheduleServiceSummaryButtonSubmit => 'Enviar solicitação';

  @override
  String get scheduleServiceSummaryButtonCancel => 'Cancelar';

  @override
  String get scheduleServiceSummaryWeekMonday => 'Segunda-feira';

  @override
  String get scheduleServiceSummaryWeekTuesday => 'Terça-feira';

  @override
  String get scheduleServiceSummaryWeekWednesday => 'Quarta-feira';

  @override
  String get scheduleServiceSummaryWeekThursday => 'Quinta-feira';

  @override
  String get scheduleServiceSummaryWeekFriday => 'Sexta-feira';

  @override
  String get scheduleServiceSummaryWeekSaturday => 'Sábado';

  @override
  String get scheduleServiceSummaryWeekSunday => 'Domingo';

  @override
  String get scheduleServiceSummaryMonthJanuary => 'janeiro';

  @override
  String get scheduleServiceSummaryMonthFebruary => 'fevereiro';

  @override
  String get scheduleServiceSummaryMonthMarch => 'março';

  @override
  String get scheduleServiceSummaryMonthApril => 'abril';

  @override
  String get scheduleServiceSummaryMonthMay => 'maio';

  @override
  String get scheduleServiceSummaryMonthJune => 'junho';

  @override
  String get scheduleServiceSummaryMonthJuly => 'julho';

  @override
  String get scheduleServiceSummaryMonthAugust => 'agosto';

  @override
  String get scheduleServiceSummaryMonthSeptember => 'setembro';

  @override
  String get scheduleServiceSummaryMonthOctober => 'outubro';

  @override
  String get scheduleServiceSummaryMonthNovember => 'novembro';

  @override
  String get scheduleServiceSummaryMonthDecember => 'dezembro';

  @override
  String get scheduleServiceSuccessTitle =>
      'Sua solicitação foi enviada com sucesso!';

  @override
  String get scheduleServiceSuccessSubtitle =>
      'Aguarde o contato para confirmação.';

  @override
  String get scheduleServiceSuccessButtonHome => 'Voltar para o início';

  @override
  String get registerVehicleInfoWhatLabel => 'O que vamos fazer';

  @override
  String get registerVehicleInfoItem1Title => 'Cadastrar o veículo';

  @override
  String get registerVehicleInfoItem1Desc =>
      'Informe os dados básicos do seu veículo.';

  @override
  String get registerVehicleInfoItem2Title => 'Ativar a garantia';

  @override
  String get registerVehicleInfoItem2Desc =>
      'Após o cadastro e validação pela franquia, você terá mais 12 meses de garantia para motor e bateria, totalizando 2 anos de proteção, conforme as condições de Termo de Garantia.';

  @override
  String get registerVehicleInfoButton => 'Começar cadastro';

  @override
  String get registerVehicleTypeTitle => 'Vamos começar!';

  @override
  String get registerVehicleTypeSubtitle =>
      'Precisamos de algumas informações para cadastrar seu veículo e validar a sua garantia.';

  @override
  String get registerVehicleTypeQuestion => 'O veículo é novo ou usado?';

  @override
  String get registerVehicleTypeNew => 'Novo';

  @override
  String get registerVehicleTypeNewDesc => '0 km';

  @override
  String get registerVehicleTypeUsed => 'Usado';

  @override
  String get registerVehicleTypeUsedDesc => 'Segunda mão';

  @override
  String get registerVehicleHasInvoice => 'Possui nota fiscal?';

  @override
  String get registerVehicleNoInvoiceWarning =>
      'A ativação completa da garantia depende da validação da nota fiscal do veículo e do chassi correspondente.';

  @override
  String get registerVehicleInvoiceTitle => 'Envie a nota fiscal';

  @override
  String get registerVehicleInvoiceSubtitle =>
      'Você pode enviar uma foto ou PDF do documento.';

  @override
  String get registerVehicleInvoiceTakePhoto => 'Tirar foto';

  @override
  String get registerVehicleInvoiceSelectFile => 'Selecionar arquivo';

  @override
  String get registerVehicleInvoiceFormats =>
      'Formatos aceitos: JPG, PNG, HEIC e PDF';

  @override
  String get registerVehicleInvoiceCompleted => 'Concluído';

  @override
  String get registerVehicleInvoiceView => 'Visualizar';

  @override
  String get registerVehicleInvoiceRemove => 'Remover';

  @override
  String get registerVehicleLoadingDoc => 'Lendo documento...';

  @override
  String get registerVehiclePurchaseTitle => 'Dados da compra';

  @override
  String get registerVehiclePurchaseSubtitle =>
      'Informe os dados da compra para validar a garantia e registrar seu veículo corretamente.';

  @override
  String get registerVehiclePurchaseDate => 'Data da compra';

  @override
  String get registerVehiclePurchaseDateHint => 'DD/MM/AAAA';

  @override
  String get registerVehiclePurchaseCnpj =>
      'CNPJ da loja onde o veículo foi adquirido';

  @override
  String get registerVehiclePurchaseCnpjHelper =>
      'Você encontra o CNPJ da loja na nota fiscal do veículo.';

  @override
  String get registerVehicleStoreDataTitle => 'Dados da loja';

  @override
  String get registerVehicleStoreCnpj => 'CNPJ';

  @override
  String get registerVehicleStoreSocialName => 'razão social';

  @override
  String get registerVehicleStoreAddress => 'endereço';

  @override
  String get registerVehicleStoreLabel => 'Loja onde o veículo foi adquirido';

  @override
  String get registerVehicleStoreHint => 'Selecione a loja';

  @override
  String get registerVehicleStoreSearchHint =>
      'Digite o nome ou endereço da loja';

  @override
  String get registerVehicleStoreNotFound =>
      'Nenhuma loja encontrada para o filtro informado';

  @override
  String get registerVehicleVehicleTitle => 'Dados do veículo';

  @override
  String get registerVehicleVehicleSubtitle =>
      'Preencha as informações de identificação do veículo conforme a documentação ou etiqueta do fabricante.';

  @override
  String get registerVehicleBatteryTitle => 'Dados da bateria';

  @override
  String get registerVehicleBatterySubtitle =>
      'Informe os dados da bateria instalada no veículo para concluir o registro.';

  @override
  String get registerVehicleNameTitle =>
      'Falta pouco para concluir seu cadastro!';

  @override
  String get registerVehicleNameSubtitle =>
      'Informe um nome para o veículo e prossiga para a assinatura dos termos de garantia e responsabilidade.';

  @override
  String get registerVehicleButtonSignTerms => 'Assinar termos';

  @override
  String get registerVehicleValidatorEmptyDate =>
      'Por favor, informe a data da compra';

  @override
  String get registerVehicleValidatorEmptyCnpj =>
      'Por favor, informe o CNPJ da loja';

  @override
  String get registerVehicleValidatorInvalidCnpj => 'CNPJ inválido';

  @override
  String get eclubTitle => 'Clube dos Chefes';

  @override
  String get eclubTryAgain => 'Tentar novamente';

  @override
  String get eclubErrorTimeout =>
      'O Clube dos Chefes demorou para responder. Tente novamente.';

  @override
  String get eclubErrorGeneric =>
      'Não foi possível abrir o Clube dos Chefes. Tente novamente.';
}
