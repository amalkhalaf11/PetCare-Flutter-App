import 'package:get/get.dart';
import 'package:pet_care_final1/models/user.dart';
import 'package:pet_care_final1/services/user_service.dart';

class ProfileController extends GetxController {
  /// حالة التحميل و الرسائل
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  /// المستخدم المعروض في الصفحة (دكتور)
  var user = Rxn<User?>(null);

  /// المستخدم الحالي (لتحديد إذا نفس المستخدم أو لا)
  var currentUser = Rxn<User?>(null);

  @override
  void onInit() {
    super.onInit();
    getCurrentUser(); // تحميل بيانات المستخدم الحالي
    getUserInfo();    // تحميل بيانات الدكتور المعروض
  }

  /// تحميل بيانات المستخدم المعروض (دكتور)
  Future<void> getUserInfo() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userId = await UserService.userId; // هنا ممكن تستبدل بـ id الدكتور المراد عرضه
      final response = await UserService.getUserInfo(userId);
      user.value = response;
    } catch (e) {
      errorMessage.value = "Failed to load user data\nError: ${e.toString()}";
    } finally {
      isLoading.value = false;
    }
  }

  /// تحميل بيانات المستخدم الحالي (لتحديد إذا نفس المستخدم)
  Future<void> getCurrentUser() async {
    try {
      final currentUserId = await UserService.userId;
      final response = await UserService.getUserInfo(currentUserId);
      currentUser.value = response;
    } catch (e) {
      print("Error loading current user: $e");
    }
  }
}



