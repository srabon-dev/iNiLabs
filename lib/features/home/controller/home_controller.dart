import 'package:inilabs/app_export.dart';

class HomeController extends GetxController{
  final ApiClient apiClient;
  HomeController(this.apiClient);

  final RxList<GithubResponseModel> repositories = <GithubResponseModel>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> getRepo(String username) async {
    if(isLoading.value) return;
    isLoading.value = true;


    try {
      final result = await apiClient.get(url: ApiUrls.getRepo(username: username));

      result.fold((failure) {
        Get.snackbar('Error', failure.message);
      }, (response) {
        if (response.statusCode == 200) {
          final List<dynamic> data = response.data;
          repositories.assignAll(
            data.map((e) => GithubResponseModel.fromJson(e)).toList(),
          );
        } else {
          Get.snackbar(
            'Error',
            "Repo not found",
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