import 'package:inilabs/app_export.dart';

class AppRouter {
  static final List<GetPage> routes = [
    GetPage(
      name: RoutePath.loginScreen,
      page: () => const LoginScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: RoutePath.homeScreen,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
  ];
}

class RoutePath {
  static const String loginScreen = '/';
  static const String homeScreen = '/home';
}
