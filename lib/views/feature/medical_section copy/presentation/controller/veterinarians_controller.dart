import 'package:get/get.dart';
import 'package:pet_care_final1/models/doctor.dart';
import 'package:pet_care_final1/services/doctor_service.dart';

class VeterinariansController extends GetxController {
  /// قائمة الأطباء
  var doctors = <Doctor>[].obs;

  /// فلترة البحث
  var searchQuery = ''.obs;

  /// حالة التحميل
  var isLoading = false.obs;

  /// رسالة خطأ
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadDoctors();
  }

  /// جلب بيانات الأطباء من السيرفر
  Future<void> loadDoctors() async {
    try {
      isLoading(true);
      errorMessage('');

      final result = await DoctorService.fetchDoctors();
      doctors.assignAll(result);
    } catch (e) {
      errorMessage("فشل تحميل الأطباء: $e");
    } finally {
      isLoading(false);
    }
  }

  /// الأطباء بعد تطبيق الفلترة
  List<Doctor> get filteredDoctors {
    if (searchQuery.isEmpty) return doctors;
    return doctors
        .where((doc) =>
            doc.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}







