import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchUtils {
	static Future<void> callPhone(String? phone) async {
		final Uri uri = Uri(scheme: 'tel', path: phone);

		if (await canLaunchUrl(uri)) {
			await launchUrl(uri);
		} else {
			debugPrint('Could not open phone dialer for $phone');
		}
	}

	static Future<void> openEmail(String? email) async {
		final Uri uri = Uri(scheme: 'mailto', path: email);

		if (await canLaunchUrl(uri)) {
			await launchUrl(uri);
		} else {
			debugPrint('Could not open email for $email');
		}
	}

	static Future<void> openWhatsApp(String? phone, [String? message]) async {
		final Uri uri = Uri.parse(
			message == null || message.isEmpty
					? 'https://wa.me/$phone'
					: 'https://wa.me/$phone?text=$message',
		);

		if (await canLaunchUrl(uri)) {
			await launchUrl(uri, mode: LaunchMode.externalApplication);
		} else {
			debugPrint('Could not open WhatsApp for $phone');
		}
	}

	static Future<void> openInstagram(String? url) async {
		if (url == null || url.isEmpty) return;

		final Uri uri = Uri.parse(url);

		if (await canLaunchUrl(uri)) {
			await launchUrl(uri, mode: LaunchMode.externalApplication);
		} else {
			debugPrint('Could not open Instagram link: $url');
		}
	}

	static Future<void> openMap(String address) async {
		final Uri url = Uri.parse(
			'https://www.google.com/maps/search/?api=1&query=$address',
		);

		if (await canLaunchUrl(url)) {
			await launchUrl(url, mode: LaunchMode.externalApplication);
		} else {
			debugPrint('Could not open map for location: $address');
		}
	}

	static Future<void> openUrl(String website) async {
		final Uri url = Uri.parse(website);

		if (await canLaunchUrl(url)) {
			await launchUrl(url, mode: LaunchMode.externalApplication);
		} else {
			debugPrint('Could not open website: $website');
		}
	}
}
