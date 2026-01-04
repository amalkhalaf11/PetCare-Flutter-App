import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/my_info_controller.dart';

class MyInfoScreen extends StatelessWidget {
  final MyInfoController controller = Get.put(MyInfoController());

  MyInfoScreen({Key? key}) : super(key: key);

  /// اختيار صورة من الكاميرا أو المعرض
  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      controller.profileImagePath.value = pickedFile.path;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Info'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // رفع صورة البروفايل
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      Obx(() {
                        return GestureDetector(
                          onTap: () => _showImageSourceActionSheet(context),
                          child: controller.profileImagePath.value.isNotEmpty
                              ? Image.file(
                                  File(controller.profileImagePath.value),
                                  height: 100,
                                  width: 120,
                                  fit: BoxFit.cover,
                                )
                              : controller.user.value != null &&
                                      controller.user.value!.photo != null
                                  ? Image.network(
                                      "${controller.user.value!.photo!}?v=${DateTime.now().millisecondsSinceEpoch}",
                                      width: 120,
                                      height: 100,
                                      key: ValueKey(DateTime.now().millisecondsSinceEpoch),
                                    )
                                  : Container(
                                      height: 100,
                                      width: 120,
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(255, 250, 227, 156),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.add_a_photo,
                                          size: 40, color: Colors.black54),
                                    ),
                        );
                      }),
                    ],
                  ),
                ),
                const Text(
                  'Upload profile photo',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 50),

            // زر Save
            Obx(() {
              if (controller.isLoading.isTrue) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    children: [
                      Text(
                        controller.errorMessage.value,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      IconButton(
                        onPressed: () => controller.updateUserPhoto(),
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                );
              }

              return Center(
                child: SizedBox(
                  width: 250,
                  child: ElevatedButton(
                    onPressed: () => controller.updateUserPhoto(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 250, 227, 156),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Save',
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  /// قائمة اختيار مصدر الصورة
  void _showImageSourceActionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}







// ///
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:pet_care_final1/views/feature/profile_screen/presentation/controller/my_info_controller.dart';

// class MyInfoScreen extends StatelessWidget {
//   final MyInfoController controller = Get.put(MyInfoController());

//   MyInfoScreen({Key? key}) : super(key: key);

//   /// اختيار صورة حسب المصدر وحفظها
//   Future<void> _pickImage(ImageSource source) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);
//     if (pickedFile != null) {
//       controller.profileImagePath.value = pickedFile.path;

//       ///Note: There is no need to save user photo locally
//       // final prefs = await SharedPreferences.getInstance();
//       // await prefs.setString('profile_image_path', pickedFile.path);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My info'),
//         centerTitle: true,

//         ///NOTE : No needed actions in internal pages
//         // actions: [
//         //   IconButton(
//         //     icon: ImageIcon(
//         //       const AssetImage('assets/images/doctor_image.png'),
//         //       size: 24,
//         //       color: Theme.of(Get.context!).iconTheme.color,
//         //     ),
//         //     onPressed: () => Get.to(() => MedicalSectionScreen()),
//         //   ),
//         //   IconButton(
//         //     icon: ImageIcon(
//         //       const AssetImage('assets/images/alerts_image.png'),
//         //       size: 24,
//         //       color: Theme.of(Get.context!).iconTheme.color,
//         //     ),
//         //     onPressed: () => Get.to(() => ReminderView()),
//         //   ),
//         // ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // صف رفع صورة البروفايل
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Flexible(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const SizedBox(height: 8),
//                       Obx(() {
//                         return GestureDetector(
//                             onTap: () => _showImageSourceActionSheet(context),
//                             child: controller.profileImagePath.value.isNotEmpty
//                                 ? Image.file(
//                                     File(controller.profileImagePath.value),
//                                     height: 100,
//                                     width: 120,
//                                     fit: BoxFit.cover)
//                                 : controller.user.value != null &&
//                                         controller.user.value!.photo != null
//                                     ? Image.network(
//                                         controller.user.value!.photo!,
//                                         width: 120,
//                                         height: 100,
//                                       )
//                                     : Container(
//                                         height: 100,
//                                         width: 120,
//                                         decoration: BoxDecoration(
//                                           color: const Color.fromARGB(
//                                               255, 250, 227, 156),
//                                           border: Border.all(
//                                               color: const Color.fromARGB(
//                                                   255, 250, 227, 156)),
//                                           borderRadius:
//                                               BorderRadius.circular(8),
//                                         ),
//                                         child: const Icon(Icons.add_a_photo,
//                                             size: 40, color: Colors.black54),
//                                       ));
//                       }),
//                     ],
//                   ),
//                 ),
//                 const Text(
//                   'Upload profile photo',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 50),

//             ///Note: There is no ability to change email
//             // معلومات البريد الإلكتروني
//             // Obx(() => _buildEditableField(
//             //       icon: Icons.email_outlined,
//             //       value: controller.isEditingEmail.value
//             //           ? controller.tempEmail.value
//             //           : controller.user.value!.email ?? "...",
//             //       isEditing: controller.isEditingEmail.value,
//             //       onEditPressed: controller.startEditingEmail,
//             //       onChanged: (value) => controller.tempEmail.value = value,
//             //       onSave: () {
//             //         if (_validateEmail(controller.tempEmail.value)) {
//             //           controller.saveChanges();
//             //         } else {
//             //           Get.snackbar('Error', 'Please enter a valid email');
//             //         }
//             //       },
//             //       label: '',
//             //     )),

//             const SizedBox(height: 40),

//             ///Note : User does not have phone number
//             // معلومات الهاتف
//             // Obx(() => _buildEditableField(
//             //       icon: Icons.phone_outlined,
//             //       label: '',
//             //       value: controller.isEditingPhone.value
//             //           ? controller.tempPhone.value
//             //           : controller.userPhone.value,
//             //       isEditing: controller.isEditingPhone.value,
//             //       onEditPressed: controller.startEditingPhone,
//             //       onChanged: (value) => controller.tempPhone.value = value,
//             //       onSave: () {
//             //         if (_validatePhone(controller.tempPhone.value)) {
//             //           controller.saveChanges();
//             //         } else {
//             //           Get.snackbar(
//             //               'Error', 'Please enter a valid phone number');
//             //         }
//             //       },
//             //     )),

//             // const SizedBox(height: 170),

//             // زر Done
//             Obx(() {
//               if (controller.isLoading.isTrue) {
//                 return const Center(
//                   child: CircularProgressIndicator(),
//                 );
//               }
//               if (controller.errorMessage.isNotEmpty) {
//                 Center(
//                   child: Column(
//                     children: [
//                       Text(controller.errorMessage.value),
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       IconButton(
//                           onPressed: () {
//                             controller.updateUserPhoto();
//                           },
//                           icon: const Icon(Icons.refresh))
//                     ],
//                   ),
//                 );
//               }
//               return Center(
//                 child: SizedBox(
//                   width: 250,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       controller.updateUserPhoto();
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 250, 227, 156),
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 40, vertical: 10),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: const Text(
//                       'Save',
//                       style: TextStyle(
//                           fontSize: 18, color: Color.fromARGB(255, 0, 0, 0)),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }

//   /// تظهر قائمة اختيار مصدر الصورة (كاميرا أو معرض)
//   void _showImageSourceActionSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.camera_alt),
//                 title: const Text('Camera'),
//                 onTap: () async {
//                   Navigator.of(context).pop();
//                   await _pickImage(ImageSource.camera);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Gallery'),
//                 onTap: () async {
//                   Navigator.of(context).pop();
//                   await _pickImage(ImageSource.gallery);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

// // // ويدجت للحقل القابل للتعديل
// // Widget _buildEditableField({
// //   required IconData icon,
// //   required String label,
// //   required String value,
// //   required bool isEditing,
// //   required VoidCallback onEditPressed,
// //   required Function(String) onChanged,
// //   required VoidCallback onSave,
// // }) {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.center,
// //     children: [
// //       Text(
// //         label,
// //         style: const TextStyle(
// //           fontSize: 14,
// //           //fontWeight: FontWeight.bold,
// //           color: Colors.grey,
// //         ),
// //       ),
// //       const SizedBox(height: 8),
// //       Row(
// //         children: [
// //           Icon(icon, size: 28, color: const Color.fromARGB(255, 0, 0, 0)),
// //           const SizedBox(width: 15),
// //           Expanded(
// //             child: isEditing
// //                 ? TextField(
// //                     controller: TextEditingController(text: value),
// //                     onChanged: onChanged,
// //                     decoration: InputDecoration(
// //                       suffixIcon: IconButton(
// //                         icon: const Icon(Icons.check, color: Colors.green),
// //                         onPressed: onSave,
// //                       ),
// //                       border: const UnderlineInputBorder(),
// //                     ),
// //                   )
// //                 : Text(
// //                     value,
// //                     style: const TextStyle(
// //                       fontSize: 18,
// //                       // fontWeight: FontWeight.w500,
// //                     ),
// //                   ),
// //           ),
// //           if (!isEditing)
// //             IconButton(
// //               icon:
// //                   const Icon(Icons.edit, color: Color.fromARGB(255, 0, 0, 0)),
// //               onPressed: onEditPressed,
// //             ),
// //         ],
// //       ),
// //     ],
// //   );
// // }
// //
// // // التحقق من صحة البريد الإلكتروني
// // bool _validateEmail(String email) {
// //   return RegExp(
// //           r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
// //       .hasMatch(email);
// // }
// //
// // // التحقق من صحة رقم الهاتف
// // bool _validatePhone(String phone) {
// //   return phone.length >= 8;
// // }
// }
