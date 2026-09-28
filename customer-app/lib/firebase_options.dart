import 'package:aride/app/config/app_config.dart';
import 'package:aride/app/config/aride_config.dart';
import 'package:aride/app/config/motochefe_config.dart';

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
	// Aride
	static FirebaseOptions get arideCurrentPlatform {
		if (kIsWeb) {
			throw UnsupportedError(
				'DefaultFirebaseOptions have not been configured for web - '
				'you can reconfigure this by running the FlutterFire CLI again.',
			);
		}

		switch (defaultTargetPlatform) {
			case TargetPlatform.android:
				return arideAndroid;
			case TargetPlatform.iOS:
				return arideIos;
			case TargetPlatform.macOS:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for macos - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			case TargetPlatform.windows:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for windows - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			case TargetPlatform.linux:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for linux - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			default:
				throw UnsupportedError(
					'DefaultFirebaseOptions are not supported for this platform.'
				);
		}
	}

	static const FirebaseOptions arideAndroid = FirebaseOptions(
		apiKey: 'AIzaSyCNO9qIUYtG6YCEilGzIjn8rTLTVMmQhTI',
		appId: '1:200825580180:android:8b6ba343cdeab04b4f6281',
		messagingSenderId: '200825580180',
		projectId: 'aride-customer-app',
		storageBucket: 'aride-customer-app.firebasestorage.app',
	);

	static const FirebaseOptions arideIos = FirebaseOptions(
		apiKey: 'AIzaSyCmgrvVFLz_dhD53NALX8mxO0MfBPfNLM4',
		appId: '1:200825580180:ios:1d38364da6acf3904f6281',
		messagingSenderId: '200825580180',
		projectId: 'aride-customer-app',
		storageBucket: 'aride-customer-app.firebasestorage.app',
		iosBundleId: 'br.com.aride.customer',
	);

	// Motochefe
	static FirebaseOptions get motochefeCurrentPlatform {
		if (kIsWeb) {
			throw UnsupportedError(
				'DefaultFirebaseOptions have not been configured for web - '
				'you can reconfigure this by running the FlutterFire CLI again.'
			);
		}

		switch (defaultTargetPlatform) {
			case TargetPlatform.android:
				return motochefeAndroid;
			case TargetPlatform.iOS:
				return motochefeIos;
			case TargetPlatform.macOS:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for macos - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			case TargetPlatform.windows:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for windows - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			case TargetPlatform.linux:
				throw UnsupportedError(
					'DefaultFirebaseOptions have not been configured for linux - '
					'you can reconfigure this by running the FlutterFire CLI again.'
				);
			default:
				throw UnsupportedError(
					'DefaultFirebaseOptions are not supported for this platform.'
				);
		}
	}

	static const FirebaseOptions motochefeAndroid = FirebaseOptions(
		apiKey: String.fromEnvironment('MOTOCHEFE_ANDROID_FIREBASE_API_KEY'),
		appId: String.fromEnvironment('MOTOCHEFE_ANDROID_FIREBASE_APP_ID'),
		messagingSenderId: String.fromEnvironment(
			'MOTOCHEFE_FIREBASE_MESSAGING_SENDER_ID',
		),
		projectId: String.fromEnvironment('MOTOCHEFE_FIREBASE_PROJECT_ID'),
		storageBucket: String.fromEnvironment('MOTOCHEFE_FIREBASE_STORAGE_BUCKET')
	);

	static const FirebaseOptions motochefeIos = FirebaseOptions(
		apiKey: String.fromEnvironment('MOTOCHEFE_IOS_FIREBASE_API_KEY'),
		appId: String.fromEnvironment('MOTOCHEFE_IOS_FIREBASE_APP_ID'),
		messagingSenderId: String.fromEnvironment(
			'MOTOCHEFE_FIREBASE_MESSAGING_SENDER_ID',
		),
		projectId: String.fromEnvironment('MOTOCHEFE_FIREBASE_PROJECT_ID'),
		storageBucket: String.fromEnvironment('MOTOCHEFE_FIREBASE_STORAGE_BUCKET'),
		iosBundleId: String.fromEnvironment('MOTOCHEFE_IOS_BUNDLE_ID')
	);

	static FirebaseOptions forAppConfig(AppConfig appConfig) {
		if (appConfig is ArideConfig) {
			return arideCurrentPlatform;
		}
		if (appConfig is MotochefeConfig) {
			return motochefeCurrentPlatform;
		}

		throw Exception('Firebase not configured to current product flavor');
	}
}
