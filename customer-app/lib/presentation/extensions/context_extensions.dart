import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

import 'package:aride/presentation/models/config/snack_bar_config.dart';
import 'package:aride/presentation/models/config/toast_config.dart';

export 'package:aride/presentation/models/config/snack_bar_config.dart';
export 'package:aride/presentation/models/config/toast_config.dart';

extension ContextExtensions on BuildContext {
	void showAppToast(String? message, ToastConfig config) {
		showToast(
			message,
			context: this,
			backgroundColor: config.backgroundColor,
			animation: StyledToastAnimation.slideToBottom,
			duration: const Duration(seconds: 5),
			textStyle: TextStyle(fontSize: 16.0, color: config.textColor)
		);
	}

	void showSnackBar(SnackBarConfig config) {
		ScaffoldMessenger.of(this).showSnackBar(
			SnackBar(
				behavior: config.behavior,
				margin: config.margin,
				elevation: config.elevation,
				backgroundColor: config.backgroundColor,
				content: config.content ?? Text(config.message ?? '')
			)
		);
	}

	void hideCurrentSnackBar() {
		ScaffoldMessenger.of(this).hideCurrentSnackBar();
	}
}
