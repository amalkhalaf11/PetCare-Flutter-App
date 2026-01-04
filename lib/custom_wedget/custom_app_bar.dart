import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/services/user_service.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';

PreferredSizeWidget customAppBar(String title) {
  return AppBar(
    title: Text(title), // العنوان حسب الباراميتر
    centerTitle: true,
    actions: [
      IconButton(
        icon: ImageIcon(
          const AssetImage('assets/images/store_image.png'),
          size: 24,
          color: Theme.of(Get.context!).iconTheme.color,
        ),
        onPressed: () async {
          /// Check if current user has a store
          bool hasStore = await UserService.hasStore;
          if (hasStore) {
            Get.toNamed(Routes.MY_STORE_MAIN);
          } else {
            Get.toNamed(Routes.STORE_WELCOME);
          }
        },
      ),
      IconButton(
        icon: ImageIcon(
          const AssetImage('assets/images/doctor_image.png'),
          size: 24,
          color: Theme.of(Get.context!).iconTheme.color,
        ),
        onPressed: () => Get.to(() => MedicalSectionScreen()),
      ),
      IconButton(
        icon: ImageIcon(
          const AssetImage('assets/images/alerts_image.png'),
          size: 24,
          color: Theme.of(Get.context!).iconTheme.color,
        ),
        onPressed: () => Get.to(() => ReminderView()),
      ),
    ],
  );
}

// PreferredSizeWidget customAppBar() {
//   return AppBar(
//     title: const Text('Store'),
//     centerTitle: true,
//     actions: [
//       IconButton(
//         icon: ImageIcon(
//           AssetImage('assets/images/store_image.png'),
//           size: 24,
//           color: Theme.of(Get.context!).iconTheme.color,
//         ),
//         onPressed: () async {
//           bool hasStore = await StoreService.getHasStore();
//           if (hasStore) {
//             Get.toNamed(Routes.MY_STORE_MAIN);
//           } else {
//             Get.toNamed(Routes.STORE_WELCOME);
//           }
//         },
//       ),
//       IconButton(
//         icon: ImageIcon(
//           const AssetImage('assets/images/doctor_image.png'),
//           size: 24,
//           color: Theme.of(Get.context!).iconTheme.color,
//         ),
//        onPressed: () => Get.to(() => MedicalSectionScreen()),
//       ),
//       IconButton(
//         icon: ImageIcon(
//           const AssetImage('assets/images/alerts_image.png'),
//           size: 24,
//           color: Theme.of(Get.context!).iconTheme.color,
//         ),
//         onPressed: () => Get.to(() => ReminderView()),
//       ),
//     ],
//   );
// }
