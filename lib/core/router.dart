import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/dashboard/screens/citizen_dashboard.dart';
import '../features/dashboard/screens/staff_dashboard.dart';
import '../features/dashboard/screens/admin_dashboard.dart';
import '../features/complaints/screens/report_complaint_screen.dart';
import '../features/complaints/screens/complaint_detail_screen.dart';
import '../features/complaints/screens/my_complaints_screen.dart';
import '../features/profile/screens/profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Authentication Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),

      // Dashboard Routes
      GoRoute(
        path: '/citizen-dashboard',
        name: 'citizen-dashboard',
        builder: (context, state) => const CitizenDashboard(),
      ),
      GoRoute(
        path: '/staff-dashboard',
        name: 'staff-dashboard',
        builder: (context, state) => const StaffDashboard(),
      ),
      GoRoute(
        path: '/admin-dashboard',
        name: 'admin-dashboard',
        builder: (context, state) => const AdminDashboard(),
      ),

      // Complaint Routes
      GoRoute(
        path: '/report-complaint',
        name: 'report-complaint',
        builder: (context, state) => const ReportComplaintScreen(),
      ),
      GoRoute(
        path: '/complaint-detail/:id',
        name: 'complaint-detail',
        builder: (context, state) {
          final complaintId = state.pathParameters['id']!;
          return ComplaintDetailScreen(complaintId: complaintId);
        },
      ),
      GoRoute(
        path: '/my-complaints',
        name: 'my-complaints',
        builder: (context, state) => const MyComplaintsScreen(),
      ),

      // Profile Route
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
  );
}
