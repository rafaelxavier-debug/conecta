import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:aride/presentation/routes/app_routes.dart';

import 'package:aride/domain/constants/routes_constants.dart';

class NavigationService {
	static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
	static final String _defaultRoute = AppRoutes.notifications;

	static Future<void> navigateFromNotification(RemoteMessage message) async {
		try {
			final NavigatorState? navigator = navigatorKey.currentState;
			if (navigator == null) return;

			final String? route = message.data['route'] as String?,
				cleanRoute = route?.trim();

			final Map<String, dynamic> routeParams = _extractRouteParams(
				message.data,
				cleanRoute
			);

			if (cleanRoute == null || cleanRoute.isEmpty) {
				await _navigateToDefaultRoute(navigator);

				return;
			}
			if (!_isValidRoute(cleanRoute)) {
				await _navigateToDefaultRoute(navigator);

				return;
			}

			await _navigateToRoute(navigator, cleanRoute, routeParams);
		} catch (e) {
			final NavigatorState? navigator = navigatorKey.currentState;

			if (navigator != null) {
				await _navigateToDefaultRoute(navigator);
			}
		}
	}

	static Map<String, dynamic> _extractRouteParams(
		Map<String, dynamic> data,
		String? cleanRoute
	) {
		final Map<String, dynamic> params = <String, dynamic>{};

		if (data.containsKey('route_params')) {
			final String? routeParams = data['route_params'] as String?;

			if (routeParams != null && routeParams.isNotEmpty) {
				try {
					final Map<String, String> parsed = Uri.parse(routeParams).queryParameters;
					params.addAll(parsed);
				} catch (e) {
					params['param'] = routeParams;
				}
			}
		}

		for (final String key in data.keys) {
			if (key.startsWith('param_')) {
				final String paramKey = key.substring(6);
				params[paramKey] = data[key];
			}
		}

		if (cleanRoute == '/equipment_detail') {
			if (data.containsKey('id')) {
				params['id'] = (data['id'] as String?)?.trim();
			}
			if (data.containsKey('name')) {
				params['name'] = (data['name'] as String?)?.trim();
			}
			if (data.containsKey('power')) {
				params['power'] = (data['power'] as String?)?.trim();
			}
			if (data.containsKey('type_of_equipment')) {
				params['type_of_equipment'] = (data['type_of_equipment'] as String?)?.trim();
			}
			if (data.containsKey('specification')) {
				params['specification'] = (data['specification'] as String?)?.trim();
			}
			if (data.containsKey('main_photo_link')) {
				params['main_photo_link'] = (data['main_photo_link'] as String?)?.trim();
			}
			if (data.containsKey('obs')) {
				params['obs'] = (data['obs'] as String?)?.trim();
			}
			if (data.containsKey('user_manual_link')) {
				params['user_manual_link'] = (data['user_manual_link'] as String?)?.trim();
			}
		}

		return params;
	}

	static Future<void> _navigateToDefaultRoute(NavigatorState navigator) async {
		try {
			await _navigateToHomeThenToRoute(navigator, _defaultRoute, {});
		} catch (e) {
			log('Error navigating to default route: $e', name: 'NavigationService');

			await navigator.pushNamed(_defaultRoute);
		}
	}

	static Future<void> _navigateToHomeThenToRoute(
		NavigatorState navigator,
		String route,
		Map<String, dynamic> params
	) async {
		final String defaultRoute = AppRoutes.notifications;

		await navigator.pushNamedAndRemoveUntil(defaultRoute, (route) => false);

		await Future.delayed(const Duration(seconds: 1));

		if (route == AppRoutes.notifications) {
			final Map<String, dynamic> refreshParams = {
				...params,
				'force_refresh': true,
				'timestamp': DateTime.now().millisecondsSinceEpoch
			};

			await navigator.pushNamed(route, arguments: refreshParams);

			return;
		}

		if (params.isNotEmpty) {
			await navigator.pushNamed(route, arguments: params);

			return;
		}

		await navigator.pushNamed(route);
	}

	static Future<void> _navigateDirectlyToRoute(
		NavigatorState navigator,
		String route,
		Map<String, dynamic> params
	) async {
		try {
			if (params.isNotEmpty) {
				await navigator.pushNamed(route, arguments: params);

				return;
			}
			await navigator.pushNamed(route);
		} catch (e) {
			log(
				'Erro na navegação direta para $route: $e',
				name: 'NavigationService'
			);
			await _navigateToDefaultRoute(navigator);
		}
	}

	static bool _isValidRoute(String route) {
		final List<String> validRoutes = AppRoutes.getAllRoutes();

		return validRoutes.contains(route);
	}

	static Future<void> _navigateToRoute(
		NavigatorState navigator,
		String route,
		Map<String, dynamic> params
	) async {
		final bool isValid = _isValidRoute(route);
		if (!isValid) {
			await _navigateToDefaultRoute(navigator);

			return;
		}

		await _navigateToHomeThenToRoute(navigator, route, params);
	}

	static Future<void> navigateFromNotificationData(
		String? route,
		String? action,
		Map<String, dynamic>? routeParams
	) async {
		try {
			final NavigatorState? navigator = navigatorKey.currentState;
			if (navigator == null) return;

			final String? cleanRoute = route?.trim();
			if (cleanRoute == '/notifications' || action == 'open_notifications') {
				await _navigateToHomeThenToRoute(
					navigator,
					AppRoutes.notifications,
					routeParams ?? {}
				);

				return;
			}

			if ((cleanRoute == null || cleanRoute.isEmpty) &&
				(action == null || action.isEmpty)
			) {
				await _navigateToDefaultRoute(navigator);

				return;
			}

			if (action != null && action.isNotEmpty) {
				await _processActionFromData(action, routeParams);

				return;
			}

			if (route != null && route.isNotEmpty) {
				if (_isValidRoute(cleanRoute!)) {
					await _navigateDirectlyToRoute(
						navigator,
						cleanRoute,
						routeParams ?? {},
					);

					return;
				}
				log('Rota inválida: $cleanRoute', name: 'NavigationService');
			}

			await _navigateToDefaultRoute(navigator);
		} catch (e) {
			log(
				'Error navigating from notification data: $e',
				name: 'NavigationService'
			);
		}
	}

	static Future<void> _processActionFromData(
		String action,
		Map<String, dynamic>? routeParams
	) async {
		final NavigatorState? navigator = navigatorKey.currentState;
		if (navigator == null) return;

		final Map<String, String> actionRouteMap = RoutesConstants.actionRouteMap;

		final String? route = actionRouteMap[action.toLowerCase()];
		if (route != null) {
			await _navigateToHomeThenToRoute(navigator, route, routeParams ?? {});

			return;
		}

		await _navigateToDefaultRoute(navigator);
	}

	static Future<void> navigateAndClearStack(
		String route, {
		Map<String, dynamic>? params
	}) async {
		try {
			final NavigatorState? navigator = navigatorKey.currentState;
			if (navigator == null) return;

			await navigator.pushNamedAndRemoveUntil(
				route,
				(route) => false,
				arguments: params
			);
		} catch (e) {
			log(
				'Error navigating and clearing stack to $route: $e',
				name: 'NavigationService'
			);
		}
	}
}
