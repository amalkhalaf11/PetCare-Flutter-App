import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/theme/theme_controller.dart';

class AppModeSetting extends StatelessWidget {
  const AppModeSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text('              App mode'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Obx(() {
          bool isDarkMode = themeController.isDarkMode.value;

          return Column(
            children: [
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildModeButton(
                    isSelected: isDarkMode,
                    selectedImage: 'assets/images/nightmoodselected.png',
                    unselectedImage: 'assets/images/nightmoodunselected.png',
                    onPressed: () => themeController.toggleTheme(true),
                  ),
                  _buildModeButton(
                    isSelected: !isDarkMode,
                    selectedImage: 'assets/images/lightmoodselected.png',
                    unselectedImage: 'assets/images/lightmoodunselected.png',
                    onPressed: () => themeController.toggleTheme(false),
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildModeButton({
    required bool isSelected,
    required String selectedImage,
    required String unselectedImage,
    required VoidCallback onPressed,
  }) {
    return MaterialButton(
      onPressed: onPressed,
      child: Image.asset(
        isSelected ? selectedImage : unselectedImage,
        width: 120,
        height: 120,
      ),
    );
  }
}

// الصفحات الثانوية
/*

class NotificationSettings extends StatelessWidget {
  const NotificationSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('          App mode')),
      body: ListView(children: [
        SizedBox(height: 50,),
        Row(children: [IconButton(onPressed: () async {
          bool hasStore = true;
          if (hasStore) {
            icon: Image.asset(
          'images/nightmoodselected.png',
         width:35,
         height: 35,
        );
          } 
        }, icon:Image.asset(
          'images/nightmoodunselected.png',
        width:160,
         height: 160,
        )
        ),
        IconButton(onPressed: () async {
          bool hasStore = true;
          if (hasStore) {
            icon: Image.asset(
          'images/lightmoodselected.png',
         width:35,
         height: 35,
        );
          } 
        }, icon:Image.asset(
          'images/lightmoodunselected.png',
        width:160,
         height: 160,
        )
        ),
        ],
        )],
        ),
    );
  }
}*/














/*import 'package:flutter/material.dart';
class AppModeSetting extends StatefulWidget {
  const AppModeSetting({super.key});

  @override
  State<AppModeSetting> createState() => _AppModeSettingsState();
}

class _AppModeSettingsState extends State<AppModeSetting> {
  bool _isNightModeSelected = false;
  bool _isDayModeSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('              App mode')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Row(
              
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildModeButton(
                  isSelected: _isNightModeSelected,
                  selectedImage: 'images/nightmoodselected.png',
                  unselectedImage: 'images/nightmoodunselected.png',
                  onPressed: () => _updateMode(true, false),
                ),
                _buildModeButton(
                  isSelected: _isDayModeSelected,
                  selectedImage: 'images/lightmoodselected.png',
                  unselectedImage: 'images/lightmoodunselected.png',
                  onPressed: () => _updateMode(false, true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _updateMode(bool nightMode, bool dayMode) {
    setState(() {
      _isNightModeSelected = nightMode;
      _isDayModeSelected = dayMode;
    });
  }

  Widget _buildModeButton({
    required bool isSelected,
    required String selectedImage,
    required String unselectedImage,
    required VoidCallback onPressed,
  }) {
    return MaterialButton(
     // padding: EdgeInsets.zero,
      /*shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),*/
      onPressed: onPressed,
      child: Container(
       /* decoration: BoxDecoration(
          border: isSelected 
              ? Border.all(color: Colors.blue, width: 2)
              : null,
          borderRadius: BorderRadius.circular(8),
        ),*/
        child: Image.asset(
          isSelected ? selectedImage : unselectedImage,
          width: 120,
          height: 120,
         // fit: BoxFit.cover,
        ),
      ),
    );
  }
}
// الصفحات الثانوية
/*

class NotificationSettings extends StatelessWidget {
  const NotificationSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('          App mode')),
      body: ListView(children: [
        SizedBox(height: 50,),
        Row(children: [IconButton(onPressed: () async {
          bool hasStore = true;
          if (hasStore) {
            icon: Image.asset(
          'images/nightmoodselected.png',
         width:35,
         height: 35,
        );
          } 
        }, icon:Image.asset(
          'images/nightmoodunselected.png',
        width:160,
         height: 160,
        )
        ),
        IconButton(onPressed: () async {
          bool hasStore = true;
          if (hasStore) {
            icon: Image.asset(
          'images/lightmoodselected.png',
         width:35,
         height: 35,
        );
          } 
        }, icon:Image.asset(
          'images/lightmoodunselected.png',
        width:160,
         height: 160,
        )
        ),
        ],
        )],
        ),
    );
  }
}*/*/