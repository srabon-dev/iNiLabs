import 'package:inilabs/app_export.dart';

class TextFieldValidator {

  static String? Function(String?) required(BuildContext context, String error) {
    return (value) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isEmpty) {
        return error;
      }
      return null;
    };
  }
}
