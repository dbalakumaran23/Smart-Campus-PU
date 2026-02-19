import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/domain/entities/user.dart';
import '../../features/auth/presentation/logic/auth_notifier.dart';
// import '../../features/auth/presentation/pages/login_page.dart'; // No longer needed for provider
import '../../features/onboarding/presentation/pages/splash_page.dart';
import '../../features/onboarding/presentation/pages/welcome_page.dart';
import '../../features/dashboard/presentation/pages/guest_home_page.dart';
import '../../features/dashboard/presentation/pages/student_home_page.dart';
import '../../features/dev/presentation/pages/screen_selector_page.dart';
import '../../features/common/presentation/pages/notification_list_page.dart';
import '../../features/common/presentation/pages/notification_detail_page.dart';
import '../../features/common/presentation/pages/profile_page.dart';
import '../../features/common/presentation/pages/department_list_page.dart';
import '../../features/common/presentation/pages/campus_map_page.dart';
import '../../features/academic/presentation/pages/timetable_page.dart';
import '../../features/academic/presentation/pages/results_page.dart';
import '../../features/transport/presentation/pages/bus_tracking_page.dart';
import '../../features/common/presentation/pages/digital_id_page.dart';
import '../../features/services/presentation/pages/taxi_booking_page.dart';
import '../../features/services/presentation/pages/food_ordering_page.dart';
import '../../features/dashboard/presentation/pages/driver_dashboard_page.dart';
import '../../features/dashboard/presentation/pages/vendor_dashboard_page.dart';

// Import the auth state provider from login page or Logic file
import '../../features/auth/presentation/pages/login_page.dart'; 

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/', 
    redirect: (context, state) {
      final isLoggedIn = authState.user != null;
      final isLoggingIn = state.uri.toString() == '/login';
      final isSplash = state.uri.toString() == '/';
      final isWelcome = state.uri.toString() == '/welcome';

      // If loading, stay on splash? Or handle via loading widget. 
      // Ideally splash page handles initial check, but here we enforce it.
      
      if (!isLoggedIn && !isLoggingIn && !isSplash && !isWelcome) {
        return '/login';
      }

      if (isLoggedIn && (isLoggingIn || isSplash || isWelcome)) {
         // Redirect based on role
         switch (authState.user!.role) {
           case UserRole.student:
             return '/student';
           case UserRole.driver:
             return '/driver/dashboard';
           case UserRole.vendor:
             return '/vendor/dashboard';
           default:
             return '/student';
         }
      }

      return null;
    },
    routes: [
      GoRoute(path: '/dev', builder: (context, state) => const ScreenSelectorPage()),
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/welcome', builder: (context, state) => const WelcomePage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/guest', builder: (context, state) => const GuestHomePage()),
      
      // Protected Routes
      GoRoute(path: '/student', builder: (context, state) => const StudentHomePage()),
      GoRoute(path: '/notifications', builder: (context, state) => const NotificationListPage()),
      GoRoute(path: '/notifications/detail', builder: (context, state) {
        final notification = state.extra as Map<String, String>? ?? {'title': 'Error', 'body': 'No details', 'date': '', 'category': 'general'};
        return NotificationDetailPage(notification: notification);
      }),
      GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
      GoRoute(path: '/departments', builder: (context, state) => const DepartmentListPage()),
      GoRoute(path: '/map', builder: (context, state) => const CampusMapPage()),
      GoRoute(path: '/academic/timetable', builder: (context, state) => const TimetablePage()),
      GoRoute(path: '/academic/results', builder: (context, state) => const ResultsPage()),
      GoRoute(path: '/transport/bus', builder: (context, state) => const BusTrackingPage()),
      GoRoute(path: '/digital-id', builder: (context, state) => const DigitalIdPage()),
      GoRoute(path: '/services/taxi', builder: (context, state) => const TaxiBookingPage()),
      GoRoute(path: '/services/food', builder: (context, state) => const FoodOrderingPage()),
      GoRoute(path: '/driver/dashboard', builder: (context, state) => const DriverDashboardPage()),
      GoRoute(path: '/vendor/dashboard', builder: (context, state) => const VendorDashboardPage()),
    ],
  );
});

