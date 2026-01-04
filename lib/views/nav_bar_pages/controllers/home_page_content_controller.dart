///
import 'package:get/get.dart';
import 'package:pet_care_final1/models/responses/home_page_content_response.dart';
import 'package:pet_care_final1/services/home_page_service.dart';

class HomePageContentController extends GetxController {
  ///
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<HomePageContentResponse> content = Rxn<HomePageContentResponse>();

  @override
  void onInit() {
    super.onInit();
    fetchHomePageContent();
  }

  ///
  Future<void> fetchHomePageContent() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await HomePageService().getHomePageContent();
      content.value = response;

    } catch (e) {
      errorMessage.value = 'Failed to load content';
      content.value = null;
    } finally {
      isLoading.value = false;
    }
  }
}
