import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/core/state/app_state.dart';
import 'package:aride/presentation/enums/splash_redirect.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/background_color_extension.dart';
import 'package:aride/presentation/pages/splash/splash_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/di/injection.dart';

class SplashPage extends StatefulWidget {
	const SplashPage({ super.key });

	@override
	State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	void handleState(AppState<SplashRedirect> state) {
		if (state.isSuccess) {
			final SplashRedirect splashRedirect = state.data is SplashRedirect ? 
				state.data as SplashRedirect : 
				SplashRedirect.onboarding;

			switch (splashRedirect) {
				case SplashRedirect.login:
					context.pushAndRemoveUntilLogin();
					break;
				case SplashRedirect.home:
					context.pushAndRemoveUntilHome();
					break;
				case SplashRedirect.onboarding:
					context.pushAndRemoveUntilOnboarding();
					break;
				case SplashRedirect.terms:
					context.pushAndRemoveUntilTerms();
					break;
			}

			return;
		}

		if (state.isError) {
			context.pushAndRemoveUntilOnboarding();
			return;
		}
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<SplashViewModel>.reactive(
			viewModelBuilder: () => getIt<SplashViewModel>(),
			onViewModelReady: (model) {
				model.splashState.onChange.listen(
					(state) => handleState(state.neu)
				);
			},
			builder: (context, model, child) {
				return Scaffold(
					body: Container(
						decoration: appConfig.getBackgroundDecoration(),
						width: double.infinity,
						height: double.infinity,
						child: Center(
							child: CircularProgressIndicator(
								color: AppColors.primary
							)
						)
					)
				);
			}
		);
	}
}
