import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../l10n/l10n.dart';
import '../models/product.dart';
import '../models/store.dart';
import '../screens/goal_screen.dart';
import '../screens/add_store_screen.dart';
import '../screens/appearance_screen.dart';
import '../screens/batch_review_screen.dart';
import '../screens/batch_screen.dart';
import '../screens/capture_screen.dart';
import '../screens/fix_capture_screen.dart';
import '../screens/history_screen.dart';
import '../screens/messages_screen.dart';
import '../screens/info_screen.dart';
import '../screens/price_trend_screen.dart';
import '../screens/privacy_screen.dart';
import '../screens/products_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/sent_captures_screen.dart';
import '../screens/sessions_screen.dart';
import '../services/location_service.dart';

class AppRoutes {
  AppRoutes._();

  static const String capture = '/capture';
  static const String products = '/products';
  static const String info = '/info';
  static const String batch = '/batch';
  static const String batchReview = '/batch-review';
  static const String history = '/history';
  static const String addStore = '/add-store';
  static const String profile = '/settings/profile';
  static const String appearance = '/settings/appearance';
  static const String sessions = '/settings/sessions';
  static const String sentCaptures = '/settings/captures';
  static const String goal = '/settings/goal';
  static const String privacy = '/settings/privacy';
  static const String messages = '/settings/messages';

  static String fix(String captureId) => '/fix/$captureId';
  static String editQueued(String clientCaptureId) =>
      '/queued/$clientCaptureId';
  static String trend(String productId) => '/trend/$productId';
}

GoRouter buildRouter() => GoRouter(
  initialLocation: AppRoutes.capture,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => Scaffold(
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: Theme.of(context).brightness == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          child: shell,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: shell.goBranch,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.document_scanner_outlined),
              selectedIcon: const Icon(Icons.document_scanner),
              label: context.l10n.listNavAdd,
            ),
            NavigationDestination(
              icon: const Icon(Icons.shopping_basket_outlined),
              label: context.l10n.listNavProducts,
            ),
            NavigationDestination(
              icon: const Icon(Icons.help_outline),
              selectedIcon: const Icon(Icons.help),
              label: context.l10n.listNavInfo,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              label: context.l10n.listNavMe,
            ),
          ],
        ),
      ),
      branches: [
        _branch(AppRoutes.capture, const CaptureScreen()),
        _branch(AppRoutes.products, const ProductsScreen()),
        _branch(AppRoutes.info, const InfoScreen()),
        _branch(AppRoutes.profile, const ProfileScreen()),
      ],
    ),
    GoRoute(
      path: AppRoutes.batch,
      builder: (context, state) => BatchScreen(
        store: state.extra! as StoreRef,
        openGallery: state.uri.queryParameters['gallery'] == '1',
      ),
    ),
    GoRoute(
      path: AppRoutes.batchReview,
      builder: (context, state) => const BatchReviewScreen(),
    ),
    GoRoute(
      path: AppRoutes.history,
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: AppRoutes.sentCaptures,
      builder: (context, state) => const SentCapturesScreen(),
    ),
    GoRoute(
      path: AppRoutes.sessions,
      builder: (context, state) => const SessionsScreen(),
    ),
    GoRoute(
      path: AppRoutes.goal,
      builder: (context, state) => const GoalScreen(),
    ),
    GoRoute(
      path: AppRoutes.messages,
      builder: (context, state) => const MessagesScreen(),
    ),
    GoRoute(
      path: AppRoutes.privacy,
      builder: (context, state) => const PrivacyScreen(),
    ),
    GoRoute(
      path: AppRoutes.appearance,
      builder: (context, state) => const AppearanceScreen(),
    ),
    GoRoute(
      path: AppRoutes.addStore,
      // The position is passed in memory, never in the location string.
      builder: (context, state) =>
          AddStoreScreen(position: state.extra! as GeoPoint),
    ),
    GoRoute(
      path: '/fix/:id',
      builder: (context, state) => FixCaptureScreen(
        captureId: state.pathParameters['id'],
        onlyAmber: state.uri.queryParameters['amber'] == '1',
      ),
    ),
    GoRoute(
      path: '/queued/:id',
      builder: (context, state) =>
          FixCaptureScreen(queuedId: state.pathParameters['id']),
    ),
    GoRoute(
      path: '/trend/:id',
      builder: (context, state) {
        // A product, or only its name where that is all the caller has.
        final extra = state.extra;
        return PriceTrendScreen(
          productId: state.pathParameters['id']!,
          title: extra is String ? extra : null,
          product: extra is Product ? extra : null,
        );
      },
    ),
  ],
);

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
);
