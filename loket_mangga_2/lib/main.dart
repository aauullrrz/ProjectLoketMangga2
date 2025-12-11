import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/auth/splash_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';
import 'pages/home/home_page.dart';
import 'pages/profile/profile_page.dart';
import 'pages/ticket/ticket_order_page.dart';
import 'pages/ticket/passenger_from_page.dart';
import 'pages/ticket/paymen_page.dart';
import 'pages/ticket/ticket_list_page.dart';
import 'pages/ticket/ticket_detail_page.dart';

void main() {
  runApp(const LoketManggaApp());
}

class LoketManggaApp extends StatelessWidget {
  const LoketManggaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loket Mangga 2',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashPage(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/home': (_) => const HomePage(),
        '/profile': (_) => const ProfilePage(),
        '/ticket-order': (_) => const TicketOrderPage(),
        '/ticket-passenger': (_) => const PassengerFromPage(),
        '/payment': (_) => const PaymenPage(),
        '/ticket-list': (_) => const TicketListPage(),
        '/ticket-detail': (_) => const TicketDetailPage(),
      },
    );
  }
}
