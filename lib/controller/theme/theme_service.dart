import 'package:inilabs/app_export.dart';

class ThemeService extends GetxService{
  final _box = GetStorage();
  final _key = AppConstant.themeKey;

  ThemeMode get theme => loadTheme() ? ThemeMode.dark : ThemeMode.light;

  bool loadTheme() => _box.read(_key) ?? false;

  void saveTheme(bool isDarkMode) => _box.write(_key, isDarkMode);

  void switchTheme() {
    Get.changeThemeMode(loadTheme() ? ThemeMode.light : ThemeMode.dark);
    saveTheme(!loadTheme());
  }
}
