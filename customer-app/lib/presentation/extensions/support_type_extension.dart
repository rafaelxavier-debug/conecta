import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:aride/l10n/app_localizations.dart';

import 'package:aride/presentation/enums/support_type.dart';

import 'package:aride/utils/launch_utils.dart';

extension SupportTypeExtension on SupportType {
	Future<void> open({
		required BuildContext context,
		required String appName,
		String? value,
		bool includeWhatsAppMessage = true
	}) async {
		if (this == SupportType.phone) {
			await LaunchUtils.callPhone(value);

			return;
		}

		if (this == SupportType.email) {
			await LaunchUtils.openEmail(value);

			return;
		}

		if (this == SupportType.whatsapp) {
			await LaunchUtils.openWhatsApp(
				value,
				includeWhatsAppMessage ? 
					Uri.encodeComponent(
						AppLocalizations.of(context)!.supportWhatsAppMessage(appName),
					) : null
			);

			return;
		}
	}

	Widget icon({Color? color, double? size}) {
		switch (this) {
			case SupportType.phone:
				return Icon(Icons.phone_outlined, color: color, size: size);

			case SupportType.email:
				return Icon(Icons.email_outlined, color: color, size: size);

			case SupportType.whatsapp:
				return FaIcon(FontAwesomeIcons.whatsapp, color: color, size: size);
		}
	}
}
