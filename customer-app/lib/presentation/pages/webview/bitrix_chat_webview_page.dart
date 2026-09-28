import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'package:aride/domain/constants/string_constants.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';

class BitrixChatWebViewPage extends StatefulWidget {
	const BitrixChatWebViewPage({ super.key });

	@override
	State<BitrixChatWebViewPage> createState() => _BitrixChatWebViewPageState();
}

class _BitrixChatWebViewPageState extends State<BitrixChatWebViewPage> {
	late final WebViewController _controller;

	final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(true);

	@override
	void initState() {
		super.initState();

		final PlatformWebViewControllerCreationParams params = 
			(WebViewPlatform.instance is WebKitWebViewPlatform) ?
				WebKitWebViewControllerCreationParams(
					allowsInlineMediaPlayback: true,
					mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{}
				) :
				const PlatformWebViewControllerCreationParams();

		_controller = WebViewController.fromPlatformCreationParams(params)
			..setJavaScriptMode(JavaScriptMode.unrestricted)
			..setNavigationDelegate(
				NavigationDelegate(
					onPageStarted: (_) {
						_isLoading.value = true;
					},
					onPageFinished: (_) {
						_isLoading.value = false;
					},
					onWebResourceError: (_) {
						_isLoading.value = false;
					},
					onHttpError: (_) {
						_isLoading.value = false;
					}
				)
			)
			..loadRequest(
				Uri.parse(StringConstants.arideChatbot)
			);

		if (_controller.platform is AndroidWebViewController) {
			AndroidWebViewController.enableDebugging(true);

			(_controller.platform as AndroidWebViewController)
				.setMediaPlaybackRequiresUserGesture(false);
		}
	}

	@override
	void dispose() {
		_isLoading.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return SafeArea(
			top: false,
			child: Scaffold(
				appBar: MainAppBar(
					title: AppLocalizations.of(context)!.ariIA,
					showBackButton: true,
					onBack: () {
						Navigator.of(context).pop();
					}
				),
				body: SafeArea(
					child: Stack(
						children: [
							WebViewWidget(
								controller: _controller
							),

							ValueListenableBuilder<bool>(
								valueListenable: _isLoading,
								builder: (context, loading, child) {
									if (!loading) return const SizedBox.shrink();

									return Container(
										width: double.infinity,
										height: double.infinity,
										color: Colors.white,
										alignment: Alignment.center,
										child: const CircularProgressIndicator()
									);
								}
							)
						]
					)
				)
			)
		);
	}
}
