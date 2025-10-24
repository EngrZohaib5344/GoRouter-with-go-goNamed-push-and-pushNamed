import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_navigation/Pages/homepage.dart';
import 'package:go_router_navigation/Pages/loginpage.dart';
import 'package:go_router_navigation/Pages/onboardpage.dart';
import 'package:go_router_navigation/Pages/splashpage.dart';

void main() => runApp(MyApp());

final isLogedIn = false;

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Go Router package',
      routerConfig: myRouter,
    );
  }

  final GoRouter myRouter = GoRouter(
    // initialLocation: '/splashpage',
    redirect: (context, state) {
      if (!isLogedIn) {
        return "/splashpage";
      } else {
        return "/homepage";
      }
    },
    routes: [
      GoRoute(
        path: '/splashpage',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboardpage',
        name: 'onboard',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/loginpage',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/homepage',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
