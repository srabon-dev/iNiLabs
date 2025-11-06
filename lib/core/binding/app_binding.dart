import 'package:dio/dio.dart';
import 'package:inilabs/app_export.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {

    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    Get.put<Dio>(dio, permanent: true);
    Get.put<ApiClient>(ApiClient(dio: dio), permanent: true);
    Get.lazyPut(() => ThemeService());
    Get.lazyPut(() => LoginController(Get.find<ApiClient>()));
    Get.lazyPut(() => HomeController(Get.find<ApiClient>()));
  }
}
