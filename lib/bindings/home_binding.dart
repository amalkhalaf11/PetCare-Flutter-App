import 'package:get/get.dart';
import 'package:pet_care_final1/controllers/nav_pages/home_controller.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/new_pet_controller.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => PetController());
  }
}
