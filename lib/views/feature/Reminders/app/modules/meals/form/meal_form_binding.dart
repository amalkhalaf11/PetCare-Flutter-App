import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/meals/form/meal_form_controller.dart';

class MealFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MealFormController>(() => MealFormController());
  }
}
