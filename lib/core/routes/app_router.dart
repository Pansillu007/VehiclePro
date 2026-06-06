import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/screens/main_navigation_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/vehicles/presentation/screens/vehicle_detail_screen.dart';
import '../../features/vehicles/presentation/screens/vehicle_form_screen.dart';
import '../../features/vehicles/data/models/vehicle_model.dart';
import '../../features/services/presentation/screens/service_timeline_screen.dart';
import '../../features/services/presentation/screens/service_record_form_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/sensors/presentation/screens/sensor_dashboard_screen.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/device_info_screen.dart';
import 'router_refresh.dart';

const _publicRoutes = {'/splash', '/login', '/register', '/forgot-password', '/auth-debug'};

bool _isProtectedRoute(String path) {
  if (_publicRoutes.contains(path)) return false;
  return path.startsWith('/dashboard') ||
      path.startsWith('/vehicles') ||
      path == '/notifications' ||
      path == '/sensors';
}

String? _authRedirect(GoRouterState state, AsyncValue authState) {
  final path = state.uri.path;

  return authState.when(
    loading: () {
      if (path == '/splash') return null;
      debugPrint('🔄 ROUTER - Auth loading → splash');
      return '/splash';
    },
    error: (_, __) {
      if (_publicRoutes.contains(path)) return null;
      debugPrint('🔄 ROUTER - Auth error → login');
      return '/login';
    },
    data: (user) {
      final isLoggedIn = user != null;

      if (isLoggedIn) {
        if (path == '/login' || path == '/register' || path == '/splash') {
          debugPrint('🔄 ROUTER - Logged in → dashboard');
          return '/dashboard';
        }
        return null;
      }

      if (path == '/splash' || _isProtectedRoute(path)) {
        debugPrint('🔄 ROUTER - Not logged in → login');
        return '/login';
      }
      return null;
    },
  );
}

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ref.watch(routerRefreshProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    debugLogDiagnostics: kDebugMode,
    refreshListenable: refresh,
    redirect: (context, state) {
      final authState = ref.read(authProvider);
      return _authRedirect(state, authState);
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) {
          debugPrint('DASHBOARD SCREEN OPENED');
          return const MainNavigationScreen();
        },
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/sensors',
        builder: (context, state) => const SensorDashboardScreen(),
      ),
      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: '/device-info',
        builder: (context, state) => const DeviceInfoScreen(),
      ),
      GoRoute(
        path: '/vehicles',
        builder: (context, state) => const MainNavigationScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const VehicleFormScreen(),
          ),
          GoRoute(
            path: 'edit',
            builder: (context, state) =>
                VehicleFormScreen(vehicle: state.extra as VehicleModel),
          ),
          GoRoute(
            path: 'detail',
            builder: (context, state) =>
                VehicleDetailScreen(vehicle: state.extra as VehicleModel),
          ),
          GoRoute(
            path: 'service-history',
            builder: (context, state) =>
                ServiceTimelineScreen(vehicle: state.extra as VehicleModel),
          ),
          GoRoute(
            path: 'service-records',
            builder: (context, state) =>
                ServiceTimelineScreen(vehicle: state.extra as VehicleModel),
            routes: [
              GoRoute(
                path: 'add',
                builder: (context, state) => ServiceRecordFormScreen(
                  vehicle: state.extra as VehicleModel,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
