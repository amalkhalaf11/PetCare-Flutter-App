import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/auth_service.dart';

class ResetPasswordController extends GetxController {
  final int userId;
  final String token;
  ResetPasswordController({required this.userId, required this.token});

  var newPassword = ''.obs;
  var confirmPassword = ''.obs;

  var isObscureNew = true.obs;
  var isObscureConfirm = true.obs;

  var passwordRequirements = <String, bool>{}.obs;
  var errorMessage = ''.obs;
  var isValid = false.obs;

  void toggleObscureNew() => isObscureNew.value = !isObscureNew.value;
  void toggleObscureConfirm() =>
      isObscureConfirm.value = !isObscureConfirm.value;

  Map<String, bool> checkPasswordRequirements(String password) {
    return {
      "At least 8 characters": password.length >= 8,
      "At least one letter": RegExp(r'[a-zA-Z]').hasMatch(password),
      "At least one number": RegExp(r'[0-9]').hasMatch(password),
    };
  }

  void updateNewPassword(String value) {
    newPassword.value = value;
    passwordRequirements.value = checkPasswordRequirements(value);
    validate();
  }

  void updateConfirmPassword(String value) {
    confirmPassword.value = value;
    validate();
  }

  void validate() {
    bool requirementsMet = !passwordRequirements.containsValue(false);

    if (newPassword.value != confirmPassword.value) {
      errorMessage.value = "Passwords do not match";
      isValid.value = false;
      return;
    }

    if (!requirementsMet) {
      errorMessage.value = "Password does not meet requirements";
      isValid.value = false;
      return;
    }

    errorMessage.value = "";
    isValid.value = true;
  }

  void resetPassword() async {
    if (!isValid.value) return;

    try {
      final result = await AuthService.resetPassword(
        userId: userId,
        newPassword: newPassword.value,
        confirmPassword: confirmPassword.value,
        token: token,
      );

      Get.snackbar("Success", result['message']);
      Get.offAllNamed(Routes.LOGINSCREEN);
    } catch (e) {
      errorMessage.value = e.toString().replaceAll("Exception: ", "");
    }
  }
}




// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ResetPasswordController extends GetxController {
//   var newPassword = ''.obs;
//   var confirmPassword = ''.obs;

//   var isObscureNew = true.obs;
//   var isObscureConfirm = true.obs;

//   var passwordRequirements = <String, bool>{}.obs;
//   var errorMessage = ''.obs;
//   var isValid = false.obs;

//   void toggleObscureNew() => isObscureNew.value = !isObscureNew.value;
//   void toggleObscureConfirm() => isObscureConfirm.value = !isObscureConfirm.value;

//   Map<String, bool> checkPasswordRequirements(String password) {
//     return {
//       "At least 8 characters": password.length >= 8,
//       "At least one letter": RegExp(r'[a-zA-Z]').hasMatch(password),
//       "At least one number": RegExp(r'[0-9]').hasMatch(password),
//     };
//   }

//   void updateNewPassword(String value) {
//     newPassword.value = value;
//     passwordRequirements.value = checkPasswordRequirements(value);
//     validate();
//   }

//   void updateConfirmPassword(String value) {
//     confirmPassword.value = value;
//     validate();
//   }

//   void validate() {
//     bool requirementsMet = !passwordRequirements.containsValue(false);
//     if (newPassword.value != confirmPassword.value) {
//       errorMessage.value = "Passwords do not match";
//       isValid.value = false;
//       return;
//     }
//     if (!requirementsMet) {
//       errorMessage.value = "Password does not meet requirements";
//       isValid.value = false;
//       return;
//     }
//     errorMessage.value = "";
//     isValid.value = true;
//   }

//   void resetPassword() {
   

//     Get.snackbar(
//       "Success",
//       "Password has been reset successfully. You can now log in.",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Colors.green.withOpacity(0.7),
//       colorText: Colors.white,
//     );

    
//     newPassword.value = '';
//     confirmPassword.value = '';
//     passwordRequirements.value = checkPasswordRequirements('');
//     isValid.value = false;
//   }
// }
