import 'dart:async';

import 'package:flutter/material.dart';

import 'package:aride/bootstrap_app.dart';

import 'package:aride/utils/firebase_utils.dart';

void main() {
	runZonedGuarded(
		() {
			WidgetsFlutterBinding.ensureInitialized();
			runApp(const BootstrapApp());
		},
		(error, stack) => FirebaseUtils.recordFatalError(error, stack)
	);
}
