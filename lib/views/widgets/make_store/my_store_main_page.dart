import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';
import 'package:pet_care_final1/views/product_card.dart';
import '../../../controllers/store/store_controller.dart';

class MyStoreMainPage extends StatefulWidget {
  const MyStoreMainPage({Key? key}) : super(key: key);

  @override
  State<MyStoreMainPage> createState() => _MyStoreMainPageState();
}

class _MyStoreMainPageState extends State<MyStoreMainPage> {
  //
  // String storeName = 'My Store';
  // String? logoPath;
  final StoreController controller = Get.put(StoreController());

  @override
  void initState() {
    super.initState();
    controller.fetchMyStore();
  }

  //
  Future<void> _pickNewLogo() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      ///
      controller.updateMyStoreLogo(pickedFile.path);

      // final prefs = await SharedPreferences.getInstance();
      // await prefs.setString('storeLogo', pickedFile.path);
      // setState(() {
      //   logoPath = pickedFile.path;
      // });
    }
  }

  //
  void _confirmDeleteStore() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Store'),
        content: const Text('Are you sure you want to delete your store?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );

    if (confirm == true) {
      await controller.deleteMyStore();
      Get.snackbar('Deleted', 'Store deleted successfully');

      ///
      Get.back();

      // final prefs = await SharedPreferences.getInstance();
      // await prefs.remove('storeName');
      // await prefs.remove('storeLogo');
      //
      // controller.allProducts.removeWhere((p) => p.storeName == storeName);

      // setState(() {
      //   storeName = 'My Store';
      //   logoPath = null;
      // });
    }
  }

  @override
  Widget build(BuildContext context) {
    controller.fetchMyStore() ;
    return Obx(() {
      if (controller.storeIsLoading.isTrue) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      //
      if (controller.storeErrorMessage.isNotEmpty) {
        return Scaffold(
          appBar: AppBar(),
          body: RefreshIndicator(
            onRefresh: controller.fetchMyStore,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 200),
                    child: Text(controller.storeErrorMessage.value),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      return Scaffold(
          appBar: AppBar(
            title: Text(controller.myStore.value!.storeName!),
            centerTitle: true,
            actions: [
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
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'delete') {
                    _confirmDeleteStore();
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text(
                      'Delete My Store',
                      style: TextStyle(color: Color.fromARGB(255, 15, 14, 14)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () => controller.fetchMyStore(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: controller.myStore.value!.logo != null
                            ? NetworkImage(controller.myStore.value!.logo!)
                            : null,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 4,
                      child: GestureDetector(
                        onTap: _pickNewLogo,
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(5),
                          child: const Icon(Icons.camera_alt, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.only(left: 16), // مسافة 16 من اليسار
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'My Products: ',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                controller.myStore.value!.products!.isEmpty ?
                const Center(child: Padding(
                  padding: EdgeInsets.only(top: 100),
                  child: Text("You don't have any products"),
                ),)
                :Expanded(
                    child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: controller.myStore.value!.products!.length,
                  itemBuilder: (context, index) {
                    final product = controller.myStore.value!.products![index];
                    return ProductCard(
                      product: product,
                      showUpdatePhotoPage: true,
                      showDeleteButton: true,
                    );
                  },
                )),
              ],
            ),
          ));
    });
  }

// Future<void> _loadStoreData() async {
//   storeName = await StoreService.getStoreName() ?? 'My Store';
//   logoPath = await StoreService.getStoreLogo();
//   setState(() {});
// }
}
