import 'package:inilabs/app_export.dart';

class LoginController extends GetxController{
  final ApiClient apiClient;

  LoginController(this.apiClient);

  final RxBool isLoading = false.obs;

  Future<void> loginUser(String username) async {
    if(isLoading.value) return;
    isLoading.value = true;


    try {
      final result = await apiClient.get(url: ApiUrls.login(username: username));

      result.fold((failure) {
          Get.snackbar('Error', failure.message);
        }, (response) {
          if (response.statusCode == 200) {
            final user = GithubLoginModel.fromJson(response.data);
            Get.offNamed('/home', arguments: user.login);
          } else {
            Get.snackbar(
              'Error',
              "User not found",
            );
          }
        },
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong',
      );
    } finally {
      isLoading.value = false;
    }
  }
}