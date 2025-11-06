import 'app_export.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      navigatorKey: Get.key,
      initialRoute: RoutePath.loginScreen,
      getPages: AppRouter.routes,

      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: Get.find<ThemeService>().theme,

      initialBinding: AppBinding(),
    );
  }
}