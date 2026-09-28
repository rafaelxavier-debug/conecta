import 'package:aride/data/network/dio_api_client.dart';
import 'package:aride/domain/entities/marketing/banner_event.dart';
import 'package:aride/domain/entities/marketing/marketing_banner.dart';
import 'package:aride/domain/repositories/banner_repository.dart';

class BannerRepositoryImpl implements BannerRepository {
	static const String _urlBanners = 'v1/banners';
	static const String _urlEvents  = 'v1/banners/events';

	final DioApiClient _client;

	BannerRepositoryImpl(this._client);

	final Map<String, List<MarketingBanner>> _cache = {};
	final Map<String, DateTime> _cacheExpiry = {};

	bool _isCacheValid(String placement) {
		final DateTime? expiry = _cacheExpiry[placement];
		if (expiry == null) return false;

		return DateTime.now().isBefore(expiry);
	}

	@override
	Future<List<MarketingBanner>> getBanners({required String placement}) async {
		if (_isCacheValid(placement)) return _cache[placement]!;

		final response = await _client.get(
			_urlBanners,
			query: {'placement': placement},
		);

		if (response.statusCode != 200) {
			throw Exception('Invalid response (${response.statusCode})');
		}

		final body = response.data as Map<String, dynamic>;
		
		final data = body['data'] as Map<String, dynamic>?;

		if (data == null) return [];

		final int ttl = (data['ttlSeconds'] as num?)?.toInt() ?? 300;
		final list = data['banners'];

		final List<MarketingBanner> banners = list is List
			? list.map((i) => MarketingBanner.fromJson(i as Map<String, dynamic>)).toList()
			: <MarketingBanner>[];

		_cache[placement] = banners;
		_cacheExpiry[placement] = DateTime.now().add(Duration(seconds: ttl));

		return banners;
	}

	@override
	Future<void> postBannerEvent(BannerEvent event) async {
		await _client.post(
			_urlEvents,
			data: {
				'events': [event.toJson()],
			},
		);
	}
}
