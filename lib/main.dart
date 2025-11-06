import 'app.dart';
import 'app_export.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(ThemeService(), permanent: true);
  runApp(const MyApp());
}

