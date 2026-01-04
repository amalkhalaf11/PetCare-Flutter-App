import 'package:get/get.dart';
import 'package:pet_care_final1/models/user.dart';
import 'package:pet_care_final1/services/user_service.dart';

class DoctorProfileController extends GetxController {
  final int doctorId; // معرف الدكتور
  DoctorProfileController(this.doctorId);

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var user = Rxn<User?>(null);

  @override
  void onInit() {
    super.onInit();
    getUserInfo();
  }

  Future<void> getUserInfo() async {
  try {
    isLoading.value = true;
    errorMessage.value = '';

    final response = await UserService.getUserInfo(doctorId);
    user.value = response;
  } catch (e, stackTrace) {
    print("Error fetching doctor info: $e");
    print(stackTrace);

    errorMessage.value = "Failed to load doctor data\nError: $e";
  } finally {
    isLoading.value = false;
  }
}

}
