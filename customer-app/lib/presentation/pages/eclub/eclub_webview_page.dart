import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:stacked/stacked.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/extensions/failure_extension.dart';

import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/pages/eclub/eclub_webview_viewmodel.dart';

class EClubWebViewPage extends StatefulWidget {
	const EClubWebViewPage({ super.key });

	@override
	State<EClubWebViewPage> createState() => _EClubWebViewPageState();
}

class _EClubWebViewPageState extends State<EClubWebViewPage> {
	static const String _bridgeChannel = 'EClubBridge';

	late final AppConfig _appConfig;
	late final EClubWebViewModel _viewModel;
	late final WebViewController _controller;

	@override
	void initState() {
		super.initState();

		_appConfig = GetIt.instance<AppConfig>();

		_viewModel = EClubWebViewModel();
		_viewModel.onNavigateBack = _closePage;

		_controller = _buildController();
	}

	WebViewController _buildController() {
		final PlatformWebViewControllerCreationParams params =
			(WebViewPlatform.instance is WebKitWebViewPlatform) ?
				WebKitWebViewControllerCreationParams(
					allowsInlineMediaPlayback: true,
					mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{}
				) :
				const PlatformWebViewControllerCreationParams();

		return WebViewController.fromPlatformCreationParams(params)
			..setJavaScriptMode(JavaScriptMode.unrestricted)
			..addJavaScriptChannel(
				_bridgeChannel,
				onMessageReceived: (message) =>
					_viewModel.onBridgeMessage(message.message)
			)
			..setNavigationDelegate(
				NavigationDelegate(
					onPageFinished: (_) => _deliverToken(),
					onWebResourceError: _onWebResourceError
				)
			);
	}

	void _deliverToken() {
		final String? script = _viewModel.tokenScript;
		if (script == null) return;

		_controller.runJavaScript(script);
	}

	void _onWebResourceError(WebResourceError error) {
		if (error.isForMainFrame == false) return;

		_viewModel.onLoadFailed();
	}

	void _closePage() {
		if (!mounted) return;

		Navigator.of(context).pop();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<EClubWebViewModel>.reactive(
			viewModelBuilder: () => _viewModel,
			onViewModelReady: (model) {
				model.loadEclub.onChange.listen((_) {
					if (!model.loadEclub.value) return;

					model.acknowledgeLoadEclub();
					_controller.loadRequest(Uri.parse(StringConstants.eclubHostPage));
				});
				model.startSession();
			},
			builder: (context, model, child) {
				return SafeArea(
					top: false,
					child: Scaffold(
						backgroundColor: AppColors.background,
						appBar: MainAppBar(
							title: AppLocalizations.of(context)!.eclubTitle,
							showBackButton: true,
							onBack: _closePage
						),
						body: SafeArea(
							child: Stack(
								children: [
									WebViewWidget(
										controller: _controller
									),

									_sessionOverlay(model.sessionState.value)
								]
							)
						)
					)
				);
			}
		);
	}

	Widget _sessionOverlay(AppState<String> state) {
		if (state.isLoading || state.isInitial) return _loadingOverlay();
		if (state.isError) return _errorOverlay(state.failure!);

		return const SizedBox.shrink();
	}

	Widget _loadingOverlay() {
		return Container(
			width: double.infinity,
			height: double.infinity,
			color: AppColors.background,
			alignment: Alignment.center,
			child: const CircularProgressIndicator()
		);
	}

	Widget _errorOverlay(Failure failure) {
		return Container(
			width: double.infinity,
			height: double.infinity,
			color: AppColors.background,
			padding: const EdgeInsets.symmetric(horizontal: 24),
			child: Column(
				mainAxisAlignment: MainAxisAlignment.center,
				crossAxisAlignment: CrossAxisAlignment.center,
				children: [
					Icon(
						Icons.warning_amber_outlined,
						size: 65,
						color: AppColors.primary
					),

					SpacerHeights.h8,

					Text(
						_errorMessage(failure),
						style: TextStyles.bodyMRegular.copyWith(
							color: AppColors.darkBorder
						),
						textAlign: TextAlign.center
					),

					SpacerHeights.h24,

					_retryButton()
				]
			)
		);
	}

	String _errorMessage(Failure failure) {
		final AppLocalizations l10n = AppLocalizations.of(context)!;

		if (failure.isTimeoutCode) return l10n.eclubErrorTimeout;

		return l10n.eclubErrorGeneric;
	}

	Widget _retryButton() {
		return MainAppButton(
			label: AppLocalizations.of(context)!.eclubTryAgain,
			onPressed: () => _viewModel.startSession(),
			textColor: _appConfig.onPrimaryColor,
			borderRadius: _appConfig.borderRadius,
			type: MainButtonType.large,
			backgroundColor: _appConfig.primaryColor
		);
	}
}
