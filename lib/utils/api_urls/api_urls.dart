import 'package:inilabs/app_export.dart';

class ApiUrls {
  static const base = AppConstant.baseURL;

  static String login({required String username}) => '$base/users/$username';
  static String getRepo({required String username}) => '$base/users/$username/repos';
}
