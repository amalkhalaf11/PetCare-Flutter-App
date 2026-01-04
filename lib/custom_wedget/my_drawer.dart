///
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/Link_files/auth_controller.dart';
import 'package:pet_care_final1/views/feature/profile_screen/presentation/widget/my_info_screen.dart';
import 'package:pet_care_final1/views/nav_bar_pages/profile_screen.dart';
import 'package:pet_care_final1/views/setting/app_mode_setting.dart';
import 'package:pet_care_final1/views/setting/language_setting.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 8),
        children: [
          const DrawerHeader(
            child: Center(
              child: Text(
                'Settings',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          _buildDrawerItem(
            context,
            icon: 'assets/images/myinfo.png',
            title: 'My info',
            page: MyInfoScreen(),
          ),
          _buildDrawerItem(
            context,
            icon: 'assets/images/appmode.png',
            title: 'App Mode',
            page: const AppModeSetting(),
          ),
          // _buildDrawerItem(
          //   context,
          //   icon: 'assets/images/language.png',
          //   title: 'Language',
          //   page: const LanguageSetting(),
          // ),
          _buildDrawerItem(
            context,
            icon: 'assets/images/deleteprofile.png',
            title: 'Delete my profile',
            page: const HelpScreen(),
          ),
          ListTile(
            leading: Image.asset('assets/images/logout.png', height: 32),
            title: const Text('Logout', style: TextStyle(fontSize: 17)),
            onTap: () async {
              await Get.find<AuthController>().logout();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context,
      {required String icon, required String title, required Widget page}) {
    return ListTile(
      leading: Image.asset(
        icon,
        height: 28,
        color: Theme.of(context).iconTheme.color,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}
