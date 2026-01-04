import 'package:get/get.dart';
import 'package:pet_care_final1/bindings/home_binding.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/MatingScreen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/advanced_filter_mating_screen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/create_mating_post_screen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/pet_mating_details_screen.dart';
import 'package:pet_care_final1/views/feature/Mating/presentation/search_mating_screen.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/meals/form/meal_form_binding.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/meals/form/meal_form_view.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/meals/meals_binding.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/meals/meals_view.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/form/reminder_form_binding.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/form/reminder_form_view.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/medicine/medicine_binding.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/medicine/medicineview.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_binding.dart';
import 'package:pet_care_final1/views/feature/Reminders/app/modules/reminder/reminder_view.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/AdoptionScreen.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/advanced_filter_adoption_screen.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/create_adoption_post_screen.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/pet_adoption_details_screen.dart';
import 'package:pet_care_final1/views/feature/adoption/presentation/search_adoption_screen.dart';
import 'package:pet_care_final1/views/feature/chat/ChatScreen.dart';
import 'package:pet_care_final1/views/feature/login/presentation/login_wedget_view.dart';
import 'package:pet_care_final1/views/feature/login/presentation/reset_password/Forgot%20Password%20Page/forgot_password_view.dart';
import 'package:pet_care_final1/views/feature/login/presentation/reset_password/OTP%20Verification%20Page/otp_verification_view.dart';
import 'package:pet_care_final1/views/feature/login/presentation/reset_password/reset_password_view.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/medical_section_screen.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/veterinarians_screen.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/widget/ai_chat_start_screen.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/my_pets_page.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/new_pet_page1.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/new_pet_page2.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/new_pet_page3.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/vaccinationspage.dart';
import 'package:pet_care_final1/views/feature/on_boarding/presentation/on_boarding_view.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/otp_verification_page.dart';
import 'package:pet_care_final1/views/feature/signup_wedget/presentation/signup_widget_view.dart';
import 'package:pet_care_final1/views/icons_store/alerts_view.dart';
import 'package:pet_care_final1/views/icons_store/doctor_view.dart';
import 'package:pet_care_final1/views/icons_store/store_page.dart';
import 'package:pet_care_final1/views/nav_bar_pages/all_chats.dart';
import 'package:pet_care_final1/views/nav_bar_pages/main_navigation/main_navigation.dart';
import 'package:pet_care_final1/views/nav_bar_pages/profile_screen.dart';
import 'package:pet_care_final1/views/splash_screen/screen_splash1.dart';
import 'package:pet_care_final1/views/splash_screen/splash_screen2.dart';
import 'package:pet_care_final1/views/widgets/make_store/my_store_main_page.dart';
import 'package:pet_care_final1/views/widgets/make_store/store_logo_location_page.dart';
import 'package:pet_care_final1/views/widgets/make_store/store_ready_page.dart';
import 'package:pet_care_final1/views/widgets/make_store/storewelcomepage.dart';
import '../views/ChatView.dart';
import '../views/add_product_view.dart';
import '../views/filter_view.dart';
import '../views/product_details_view.dart';
import '../views/search_view.dart';
import '../views/store_view.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.HOME,
      page: () => MainNavigation(),
      binding: HomeBinding(),
    ),

    GetPage(name: Routes.STORE, page: () => StoreView()),
    GetPage(name: Routes.ADD_PRODUCT, page: () => const AddProductView()),
    GetPage(
      name: Routes.PRODUCT_DETAILS,
      page: () => const ProductDetailsView(),
    ),
    GetPage(name: Routes.SEARCH, page: () => SearchView()),
    GetPage(name: Routes.FILTER, page: () => FilterView()),
    GetPage(name: Routes.CHAT, page: () => ChatView()),
    GetPage(name: Routes.VETERINARIANS, page: () => VeterinariansScreen()),
    GetPage(name: Routes.ALL_CHATS, page: () => AllChatsScreen()),

    GetPage(name: Routes.ALERTS, page: () => AlertsView()),
    GetPage(name: Routes.DOCTOR, page: () => DoctorView()),
    // GetPage(name: Routes.MY_STORE, page: () => MyStorePage()),
    GetPage(
      name: Routes.MY_STORE,
      page: () => MyStorePage(),
      //middlewares: [AuthMiddleware()],
    ),

    GetPage(name: Routes.STORE_WELCOME, page: () => const StoreWelcomePage()),
    GetPage(
      name: Routes.STORE_LOGO_LOCATION,
      page: () => StoreLogoLocationPage(),
    ),
    GetPage(name: Routes.STORE_READY, page: () => StoreReadyPage()),
    GetPage(name: Routes.MY_STORE_MAIN, page: () => const MyStoreMainPage()),

    GetPage(name: Routes.SPLASH_SCREEN_1, page: () => SplashScreen1()),
    GetPage(name: Routes.SPLASH_SCREEN_2, page: () => SplashScreen2()),

    GetPage(name: Routes.ON_BOARDING_VIEW, page: () => OnBoardingView()),

    GetPage(name: Routes.NEW_PET_PAGE_1, page: () => PetPage1()),
    GetPage(name: Routes.NEW_PET_PAGE_2, page: () => PetPage2()),
    GetPage(name: Routes.NEW_PET_PAGE_3, page: () => PetPage3()),
    GetPage(name: Routes.MY_PET_PAGE, page: () => MyPetsPage()),
    GetPage(
      name: Routes.VACCINEPAGE,
      page: () => VaccinePage(petId: Get.arguments),
    ),

    GetPage(name: Routes.ProfileScreen, page: () => ProfileScreen()),

    GetPage(name: Routes.LOGINSCREEN, page: () => LoginScreen()),
    GetPage(name: Routes.SIGNUPSCREEN, page: () => const SignupScreen()),

    GetPage(name: Routes.ADOPTION_SCREEN, page: () => AdoptionScreen()),
    GetPage(
      name: Routes.ADOPTION_FILTER,
      page: () => const AdvancedFilterScreen(),
    ),
    GetPage(
      name: Routes.CREATE_ADOTION_POST_SCREEN,
      page: () => CreatePostScreen(),
    ),
    GetPage(
      name: Routes.ADOPTION_DETAILS,
      page: () => PetDetailsScreen(post: Get.arguments),
    ),
    GetPage(name: Routes.ADOPTION_SEARCH, page: () => SearchAdoptionScreen()),

    GetPage(
      name: Routes.MATING_FILTER,
      page: () => AdvancedFilterMatingScreen(),
    ),
    GetPage(name: Routes.MATING_SEARCH, page: () => SearchMatingScreen()),
    GetPage(
      name: Routes.MATING_DETAILS,
      page: () => MatingDetailsScreen(post: Get.arguments),
    ),
    GetPage(name: Routes.MATING_SCREEN, page: () => PetMatingScreen()),
    GetPage(
      name: Routes.CREATE_MATING_POST_SCREEN,
      page: () => CreateMatingPostScreen(),
    ),

    GetPage(name: Routes.MEDICAL_SECTION, page: () => MedicalSectionScreen()),

    GetPage(
      name: Routes.OTP_VERIFAICTION,
      page: () => const OtpVerificationPage(),
    ),

    GetPage(
      name: Routes.reminder_view,
      page: () => ReminderView(),
      binding: ReminderBinding(),
    ),
    GetPage(
      name: Routes.MEALS,
      page: () => MealsView(),
      binding: MealsBinding(),
    ),
    GetPage(
      name: Routes.MEAL_FORM,
      page: () => MealFormView(),
      binding: MealFormBinding(),
    ),
    GetPage(
      name: Routes.REMINDER_FORM,
      page: () => ReminderFormView(),
      binding: ReminderFormBinding(),
    ),
    GetPage(
      name: Routes.MEDICINE,
      page: () => MedicineView(),
      binding: MedicineBinding(),
    ),

    // GetPage(name: Routes.RESET_PASSWORD, page: () => ResetPasswordView()),
    
    GetPage(name: '/forgot_password', page: () => ForgotPasswordView()),
    GetPage(name: '/otp_verification', page: () => OtpVerificationView()),
    GetPage(name: '/reset_password', page: () => ResetPasswordView()),

    GetPage(name: '/ai_chat', page: () => AIChatStartScreen()),
      GetPage(name: '/vets', page: () => VeterinariansScreen()),
      GetPage(name: '/create_post', page: () => CreatePostScreen()),

      GetPage(
      name: Routes.CHAT_SCREEN,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return ChatScreen(
          conversationId: args['conversationId'],
          otherUserName: args['otherUserName'],
          otherUserPhoto: args['otherUserPhoto'],
        );
      },
    ),

  ];
}
