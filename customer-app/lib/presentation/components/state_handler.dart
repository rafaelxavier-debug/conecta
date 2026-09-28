import 'package:flutter/material.dart';

import 'package:aride/core/state/app_state.dart';
import 'package:aride/core/errors/failure.dart';
import 'package:aride/core/errors/failures/session_expired_failure.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/app/theme/text_styles.dart';

import 'package:aride/presentation/theme/app_colors.dart';
import 'package:aride/presentation/extensions/context_extensions.dart';
import 'package:aride/presentation/extensions/navigation_extension.dart';
import 'package:aride/presentation/extensions/spacer_heights_extension.dart';

class StateHandler<T> extends StatelessWidget {
	final AppState<T> state;
	final Color toastBackgroundColor, toastTextColor;
	final Widget Function(T data) contentBuilder;
	final String? emptyMessage;
	final Widget? loadingWidget, emptyWidget, errorWidget, errorAction;

	const StateHandler({
		super.key,
		required this.state,
		required this.toastBackgroundColor,
		required this.toastTextColor,
		required this.contentBuilder,
		this.emptyMessage,
		this.loadingWidget,
		this.emptyWidget,
		this.errorWidget,
		this.errorAction
	});

	@override
	Widget build(BuildContext context) {
		if (state.isLoading) {
			return loadingWidget ?? const Center(child: CircularProgressIndicator());
		}

		if (state.isError) {
			final Failure? failure = state.failure;

			if (failure is SessionExpiredFailure) {
				WidgetsBinding.instance.addPostFrameCallback((_) {
					if (!context.mounted) return;

					context
					..showAppToast(
						AppLocalizations.of(context)!.errorSessionExpired,
						ToastConfig(
							backgroundColor: toastBackgroundColor,
							textColor: toastTextColor
						)
					)
					..pushAndRemoveUntilLogin();
				});

				return const SizedBox.shrink();
			}

			return errorWidget ??
				SizedBox.expand(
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
								state.failure?.message ?? 'An error happend',
								style: TextStyles.bodyMRegular.copyWith(
									color: AppColors.darkBorder
								),
								textAlign: TextAlign.center
							),

							if (errorAction != null) ...[SpacerHeights.h16, errorAction!]
						]
					)
				);
		}

		if (state.isEmpty) {
			return emptyWidget ??
				SizedBox.expand(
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
								emptyMessage ?? 'No data found',
								style: TextStyles.bodyMRegular.copyWith(
									color: AppColors.darkBorder
								),
								textAlign: TextAlign.center
							)
						]
					)
				);
		}

		if (state.isInitial) {
			return const SizedBox.shrink();
		}

		return contentBuilder(state.data as T);
	}
}
