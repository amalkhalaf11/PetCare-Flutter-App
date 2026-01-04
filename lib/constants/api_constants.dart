//
//
//
class ApiConstants {
  ///
  // static const String baseUrl = "https://petcareapplication.pythonanywhere.com";
  static const String baseUrl = 'http://192.168.5.8:8000';
  ///TODO : Add more configs for web socket if needed
  static const String webSocket = "" ;

  /// Account
  static const String signUp = "/account/sign_up";
  static const String verifyOTPSignUp = "/account/verify_otp/sign_up";
  static const String getAccount = "/account/get_account/{user_id}" ;
  static const String updateUserPhoto = "/account/update_user_photo/{user_id}" ;
  static const String refreshToken = "/token/refresh" ;
  static const String forgotPassword = "/account/forgot_password" ;
  static const String resetPassword = "/account/reset_password/{user_id}" ;
  static const String verifyOTPForgotPassword = "/account/verify_otp/forgot_password" ;

  /// Home
  static const String homePageContent = "/homepage";

  /// Pets
  static const String getUserPets = "/pet/get_user_pets";

  /// Store
  static const String createStore = "/store/create";
  static const String getStore = "/store/get/{store_id}";
  static const String updateStoreLogo = "/store/update/{store_id}";
  static const String deleteStore = "/store/delete/{store_id}";

  /// Posts
  static String get adoption => "adoption";
  static String get breeding => "breeding";
  static const String getAllPosts = "/post/{post_type}/get";
  static const String addPost = "/post/{post_type}/add/{pet_id}";
  // static const String getPost = "/post/{post_type}/get/{post_id}";
  static const String getPost = "/post/{post_type}/get/{post_id}";
  static const String deletePost = "/post/{post_type}/delete/{post_id}";
  static const String filterPosts = "/post/{post_type}/filter";
  static const String searchPosts = "/post/{post_type}/search";

  /// Products
  static const String addProduct = "/product/add";
  static const String getProduct = "/product/get/{product_id}";
  static const String getAllProducts = "/product/get";
  static const String filterProducts = "/product/filter";
  static const String searchProduct = "/product/search";
  static const String updateProductPhoto = "/product/update/{product_id}";
  static const String deleteProduct = "/product/delete/{product_id}";

  /// Doctor
  static const String joinAsDoctor = "/doctor/join";
  static const String updateCertificate = "/doctor/update_certificate_image/{user_id}";
  static const String doctorAddPost = "/doctor/add_post";
  static const String doctorGetPosts = "/doctor/get_posts";
}
