import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';

import 'package:aride/presentation/enums/register_user_step.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/pages/register/user/register_user_viewmodel.dart';
import 'package:aride/presentation/pages/register/user/register_user_step_personal_data.dart';
import 'package:aride/presentation/pages/register/user/register_user_step_password.dart';
import 'package:aride/presentation/pages/register/user/register_user_step_contact.dart';
import 'package:aride/di/injection.dart';

class RegisterUserPage extends StatefulWidget {
	const RegisterUserPage({ super.key });

	@override
	State<RegisterUserPage> createState() => _RegisterUserPageState();
}

class _RegisterUserPageState extends State<RegisterUserPage> {
	late final AppConfig appConfig;

	final GlobalKey<FormState> _personalDataFormKey = GlobalKey<FormState>(),
		_genderFormKey = GlobalKey<FormState>(),
		_passwordFormKey = GlobalKey<FormState>(),
		_contactFormKey = GlobalKey<FormState>();

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	void _submit(GlobalKey<FormState> formKey, Function onSubmit) {
		FocusScope.of(context).unfocus();

		if (formKey.currentState!.validate()) {
			onSubmit();
		}
	}

	@override
	Widget build(BuildContext context) {
		final bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

		return ViewModelBuilder<RegisterUserViewModel>.reactive(
			viewModelBuilder: () => getIt<RegisterUserViewModel>(),
			onViewModelReady: (model) {
				model.registerState.onChange.listen(
					(state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () { context.pushAndRemoveUntilTerms(); }
						);
					}
				);
			},
			builder: (context, model, child) {
				return GestureDetector(
					onTap: () {
						FocusScope.of(context).unfocus();
					},
					child: Scaffold(
						resizeToAvoidBottomInset: true,
						appBar: MainAppBar(
							title: AppLocalizations.of(context)!.register,
							showBackButton: true,
							onBack: () => Navigator.of(context).pop()
						),
						body: Container(
							decoration: appConfig.getBackgroundDecoration(),
							width: double.infinity,
							height: double.infinity,
							child: SafeArea(
								child: Padding(
									padding: const EdgeInsets.symmetric(
										horizontal: 24,
										vertical: 16
									),
									child: Column(
										children: [
											if (model.registerStep.value == RegisterUserStep.personalData)
											Expanded(
												child: RegisterUserStepPersonalData(
													appConfig: appConfig,
													formKey: _personalDataFormKey,
													nameController: model.nameController,
													civilNameController: model.civilNameController,
													lastNameController: model.lastNameController,
													dateOfBirthController: model.dateOfBirthController,
													isSocialNameChecked: model.isSocialNameChecked.value,
													showInfoCard: model.showInfoCard.value,
													selectedGender: model.selectedGender.value,
													setGender: (String? value) => model.setGender(value),
													toggleSocialName: (bool? value) => model.toggleSocialName(value),
													toggleInfoCard: () => model.toggleInfoCard()
												)
											),
											
											if (model.registerStep.value == RegisterUserStep.contact)
											Expanded(
												child: RegisterUserStepContact(
													appConfig: appConfig,
													formKey: _contactFormKey,
													phoneController: model.phoneController,
													emailController: model.emailController,
													cpfController: model.cpfController
												)
											),

											if (model.registerStep.value == RegisterUserStep.password)
											Expanded(
												child: RegisterUserStepPassword(
													appConfig: appConfig,
													formKey: _passwordFormKey,
													passwordController: model.passwordController,
													confirmPasswordController: model.confirmPasswordController,
													hasTyped: model.password.isNotEmpty,
													hasMinLength: model.hasMinLength,
													hasUppercase: model.hasUppercase,
													hasLowercase: model.hasLowercase,
													hasNumber: model.hasNumber,
													hasSpecial: model.hasSpecial,
													isPasswordObscured: model.isPasswordObscured.value,
													isConfirmPasswordObscured: model.isConfirmPasswordObscured.value,
													password: model.password,
													setPassword: (String value) => model.setPassword(value),
													setConfirmPassword: (String value) => model.setConfirmPassword(value),
													togglePasswordVisibility: () => model.togglePasswordVisibility(),
													toggleConfirmPasswordVisibility: () => model.toggleConfirmPasswordVisibility()
												)
											),

											if (!isKeyboardOpen)
											_buildButton(
												model.registerStep.value,
												model.isBusy,
												(GlobalKey<FormState> formKey) {
													_submit(
														formKey,
														() => model.nextStep()
													);
												}
											)
										]
									)
								)
							)
						)
					)
				);
			}
		);
	}

	Widget _buildButton(
		RegisterUserStep step,
		bool isBusy,
		Function(GlobalKey<FormState>) onNext
	) {
		final GlobalKey<FormState> formKey = _getFormKey(step);

		return MainAppButton(
			label: _getButtonText(step),
			onPressed: () { onNext(formKey); },
			textColor: appConfig.onPrimaryColor,
			borderRadius: appConfig.borderRadius,
			type: MainButtonType.large,
			backgroundColor: appConfig.primaryColor,
			isLoading: isBusy
		);
	}

	GlobalKey<FormState> _getFormKey(RegisterUserStep step) {
		if (step == RegisterUserStep.password) {
			return _passwordFormKey;
		}
		if (step == RegisterUserStep.gender) {
			return _genderFormKey;
		}
		if (step == RegisterUserStep.contact) {
			return _contactFormKey;
		}

		return _personalDataFormKey;
	}

	String _getButtonText(RegisterUserStep step) {
		if (step == RegisterUserStep.password) {
			return AppLocalizations.of(context)!.register;
		}

		return AppLocalizations.of(context)!.introButtonNext;
	}
}
