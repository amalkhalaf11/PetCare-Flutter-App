import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:pet_care_final1/controllers/nav_pages/home_controller.dart';
import 'package:pet_care_final1/custom_wedget/my_drawer.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/my_pets_page.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/new_pet_page1.dart';
import 'package:pet_care_final1/views/nav_bar_pages/all_chats.dart';
import 'package:pet_care_final1/views/nav_bar_pages/home_page.dart';
import 'package:pet_care_final1/views/nav_bar_pages/profile_screen.dart';

class MainNavigation extends StatelessWidget {
  MainNavigation({super.key});

  final HomeController controller = Get.put(HomeController());

  final List<String> titles = [
    'Home',
    'My Pets',
    'Add Pet',
    'Profile',
    'Chat',
  ];

  final List<Widget> pages = [
    HomePage(),
    MyPetsPage(),
    PetPage1(),
    ProfileScreen(),
    AllChatsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentIndex = controller.currentIndex.value;

      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
          title: Text(
            titles[currentIndex],
            textAlign: TextAlign.center,
          ),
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
          ],
        ),
        drawer: currentIndex == 3 ? const MyDrawer() : null,
        body: IndexedStack(
          index: currentIndex,
          children: pages,
        ),
        bottomNavigationBar: ConvexAppBar(
          style: TabStyle.flip,
          items: const [
            TabItem(icon: Icon(Icons.home), title: 'Home'),
            TabItem(icon: Icon(Icons.pets), title: 'My Pets'),
            TabItem(icon: Icon(Icons.add), title: 'Add'),
            TabItem(icon: Icon(Icons.person), title: 'Profile'),
            TabItem(icon: Icon(Icons.chat), title: 'Chat'),
          ],
          initialActiveIndex: currentIndex,
          onTap: controller.changeTab,
          backgroundColor:
              Theme.of(context).bottomNavigationBarTheme.backgroundColor,
          color: Theme.of(context).bottomNavigationBarTheme.unselectedItemColor,
          activeColor:
              Theme.of(context).bottomNavigationBarTheme.selectedItemColor,
        ),
      );
    });
  }
}
