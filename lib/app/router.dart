import 'package:go_router/go_router.dart';
import 'package:delivery_boy_flutter/app/app_shell.dart';
import 'package:delivery_boy_flutter/features/auth/presentation/login_screen.dart';
import 'package:delivery_boy_flutter/features/home/home_screen.dart';
import 'package:delivery_boy_flutter/features/orders/orders_screen.dart';
import 'package:delivery_boy_flutter/features/orders/presentation/order_detail_screen.dart';
import 'package:delivery_boy_flutter/features/map/presentation/map_screen.dart';
import 'package:delivery_boy_flutter/features/profile/profile_screen.dart';
import 'package:delivery_boy_flutter/features/earnings/presentation/earnings_screen.dart';
import 'package:delivery_boy_flutter/features/profile/presentation/app_settings_screen.dart';
import 'package:delivery_boy_flutter/features/profile/presentation/notification_screen.dart';
import 'package:delivery_boy_flutter/features/profile/presentation/help_support_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/order/:id',
      builder: (context, state) => OrderDetailScreen(
        orderId: state.pathParameters['id'] ?? '',
      ),
    ),
    GoRoute(
      path: '/earnings',
      builder: (context, state) => const EarningsScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const AppSettingsScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      path: '/help',
      builder: (context, state) => const HelpSupportScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/orders',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: OrdersScreen(),
          ),
        ),
        GoRoute(
          path: '/map',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: MapScreen(),
          ),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProfileScreen(),
          ),
        ),
      ],
    ),
  ],
);
