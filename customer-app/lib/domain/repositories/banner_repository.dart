import 'package:aride/domain/entities/marketing/banner_event.dart';
import 'package:aride/domain/entities/marketing/marketing_banner.dart';

abstract class BannerRepository {
	Future<List<MarketingBanner>> getBanners({required String placement});
	Future<void> postBannerEvent(BannerEvent event);
}
