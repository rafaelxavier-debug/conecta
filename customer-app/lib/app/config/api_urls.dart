import 'package:aride/domain/enums/environment.dart';

class ApiUrls {
	final String apiUrl, trackingApiUrl;

	const ApiUrls({
		required this.apiUrl,
		required this.trackingApiUrl
	});

	factory ApiUrls.fromEnvironment(Environment environment) {
		switch (environment) {
			case Environment.prod:
			case Environment.prodDebug:
				return const ApiUrls(
					apiUrl: 'https://api.aride.com.br/',
					trackingApiUrl: 'https://tracking.aride.com.br/'
				);

			case Environment.homolog:
				return const ApiUrls(
					apiUrl: 'https://aride-api-homolog.herokuapp.com/',
					trackingApiUrl: 'https://hom-tracking.aride.com.br/'
				);
		}
	}
}
