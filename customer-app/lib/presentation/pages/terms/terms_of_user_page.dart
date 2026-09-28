import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/core/state/app_state.dart';

import 'package:aride/domain/entities/term_of_use.dart';

import 'package:aride/presentation/components/main/main_app_bar.dart';
import 'package:aride/presentation/components/main/main_button.dart';
import 'package:aride/presentation/components/state_handler.dart';
import 'package:aride/presentation/pages/terms/terms_of_use_viewmodel.dart';
import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/app_state_handler.dart';

import 'package:aride/utils/noop.dart';
import 'package:aride/di/injection.dart';

class TermsOfUserPage extends StatefulWidget {
	const TermsOfUserPage({ super.key });

	@override
	State<TermsOfUserPage> createState() => _TermsOfUserPageState();
}

class _TermsOfUserPageState extends State<TermsOfUserPage> {
	final ScrollController _scrollController = ScrollController();

	late final AppConfig appConfig;

	@override
	void initState() {
		super.initState();
		appConfig = GetIt.instance<AppConfig>();
	}

	@override
	void dispose() {
		super.dispose();
		_scrollController.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return ViewModelBuilder<TermsOfUseViewModel>.reactive(
			viewModelBuilder: () => getIt<TermsOfUseViewModel>(),
			onViewModelReady: (model) {
				_scrollController.addListener(() {
					model.handleScroll(
						_scrollController.position.pixels,
						_scrollController.position.maxScrollExtent
					);
				});

				model
					..fetchTerm()
					..acceptTermState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () {
								context.pushAndRemoveUntilHome();
							}
						);
					})
					..logoutState.onChange.listen((state) {
						if (!context.mounted) return;

						context.handleAction(
							state: state.neu,
							appConfig: appConfig,
							onSuccess: () {
								context.pushAndRemoveUntilLogin();
							}
						);
					});
			},
			builder: (context, model, child) {
				final AppState<TermOfUser> state = model.termsState.value;

				return Scaffold(
					appBar: MainAppBar(
						title: AppLocalizations.of(context)!.termsOfUseTitle,
						showBackButton: true,
						showNotifications: false,
						onBack: () => model.cancelAndLogout()
					),
					body: StateHandler<TermOfUser>(
						state: state,
						toastBackgroundColor: appConfig.primaryColor,
						toastTextColor: appConfig.onPrimaryColor,
						contentBuilder: (term) {
							return SafeArea(
								child: Column(
									children: [
										_buildDarkHeader(),
										Expanded(child: _buildContent(term)),
										_buildBottomButton(model, term)
									]
								)
							);
						}
					)
				);
			}
		);
	}

	Widget _buildDarkHeader() {
		return Container(
			width: double.infinity,
			color: AppColors.backgroundTop,
			child: Column(
				children: [
					SpacerHeights.h24,

					Image.asset(
						appConfig.logoPath,
						fit: BoxFit.contain,
						height: 48
					),

					SpacerHeights.h24,

					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 32.0),
						child: Text(
							AppLocalizations.of(context)!.termsOfUseDescription,
							textAlign: TextAlign.center,
							style: TextStyles.bodyMRegular
						)
					),

					SpacerHeights.h16,

					Container(
						height: 8,
						width: double.infinity,
						color: AppColors.primary
					)
				]
			)
		);
	}

	Widget _buildContent(TermOfUser term) {
		return Scrollbar(
			controller: _scrollController,
			thumbVisibility: true,
			child: Markdown(
				controller: _scrollController,
				data: term.content,
				padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
				styleSheet: MarkdownStyleSheet(
					h1: TextStyles.h4.copyWith(
						color: Colors.black
					),
					h2: TextStyles.bodyMEmphasis.copyWith(
						color: Colors.black,
						height: 2.0
					),
					p: TextStyles.bodyMRegular.copyWith(
						color: Colors.black87,
						height: 1.5
					),
					listBullet: const TextStyle(color: Colors.black87)
				)
			)
		);
	}

	Widget _buildBottomButton(TermsOfUseViewModel model, TermOfUser term) {
		final bool isActive = model.canAccept.value,
			isLoading = model.acceptTermState.value.isLoading || 
				model.logoutState.value.isLoading;

		return Padding(
			padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
			child: MainAppButton(
				label: AppLocalizations.of(context)!.termsOfUseButtonAccept,
				onPressed: isActive && !isLoading ? 
					() => model.acceptTerm(term) : 
					doNothing,
				type: MainButtonType.none,
				backgroundColor: isActive ? 
					AppColors.primary : 
					AppColors.primaryDark,
				textColor: appConfig.onPrimaryColor,
				borderRadius: 24,
				fontWeight: FontWeight.w600,
				fontSize: 14,
				isLoading: isLoading
			)
		);
	}
}
