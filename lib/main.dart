import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/Link_files/auth_controller.dart';
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/controllers/store/store_controller.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/theme/theme_controller.dart';
import 'package:pet_care_final1/theme/themes.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/services/notification_service.dart';
import 'package:pet_care_final1/views/feature/login/presentation/controller/login_controller.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/Post_controller.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/controller/signup_controller.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Riyadh'));

  await NotificationService.init();
  await requestPermissions();


final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();



  await NotificationService.rescheduleSavedNotifications();

  final prefs = await SharedPreferences.getInstance();

  final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
  final bool isDarkMode = prefs.getBool(ThemeController.themeKey) ?? false;

  final themeController = Get.put(ThemeController());
  themeController.isDarkMode.value = isDarkMode;
  Get.changeThemeMode(isDarkMode ? ThemeMode.dark : ThemeMode.light);

  Get.put(SignupController());
  Get.put(StoreController());
  // Get.put(AdoptionController());
  Get.put(LoginController());
  Get.lazyPut<PostController>(() => PostController());
  Get.put(AuthController());
  Get.put(PostController());


  final initialRoute =
      isFirstTime ? Routes.SPLASH_SCREEN_1 : await getNextRoute();


  runApp(MyApp(initialRoute: initialRoute));
}

Future<String> getNextRoute() async {
  final token = await TokenManager.getToken();
  return (token != null && token.isNotEmpty) ? Routes.HOME : Routes.LOGINSCREEN;
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Pet Care',
          initialRoute: initialRoute,
          getPages: AppPages.pages,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeController.isDarkMode.value
              ? ThemeMode.dark
              : ThemeMode.light,
        );
      },
    );
  }
}




Future<void> requestPermissions() async {
  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final androidImplementation =
      flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
  await androidImplementation?.requestNotificationsPermission();
}