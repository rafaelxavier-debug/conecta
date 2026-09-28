import 'package:flutter_test/flutter_test.dart';

import 'package:aride/presentation/routes/app_routes.dart';

void main() {
  group('AppRoutes', () {
    test('includes tracking routes in the notification-valid route list', () {
      final List<String> routes = AppRoutes.getAllRoutes();

      expect(routes, contains(AppRoutes.tracking));
      expect(routes, contains(AppRoutes.trackingHistory));
    });
  });
}
