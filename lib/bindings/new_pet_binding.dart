// lib/bindings/new_pet_binding.dart
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/new_pet_controller.dart';

class NewPetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PetController());
  }
}
