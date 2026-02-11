
import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/login.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/rePass.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/super.dart';
import '../../../core/const/appcolors.dart';
import '../data_layer/sources/authService.dart';
import '../data_layer/model/authModel.dart';
import '../presentation_layer/screens/otbVerification.dart';

enum OtpPurpose {
  verifyAccount,   // 1
  forgetPassword,  // 0
}

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  /// ================= TEXT CONTROLLERS =================
  final phoneController = TextEditingController();
  final phoneControllerResetPassword = TextEditingController() ;
  final phoneControllerRigister = TextEditingController();

  final passwordController = TextEditingController();
  final passwordControllerRigister = TextEditingController();
  final confirmPasswordControllerRigister = TextEditingController();

  final ResetpasswordController = TextEditingController() ;
  final ConfirmResetPasswordController = TextEditingController();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  
  /// ================= FORM KEYS =================
  final loginFormKey = GlobalKey<FormState>();
  final signUpFormKey = GlobalKey<FormState>();
  final provider =  GlobalKey<FormState>();

  /// ================= UI STATES =================
  final isLoading = false.obs;

  // Password visibility
  final isLoginPasswordHidden = true.obs;
  final isSignUpPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;
  final isConfirmResetPasswordHidden = true.obs ;
  final isResetPasswordHidden = true.obs ;

  final agreeToTerms = false.obs;

  /// ================= LOCATIONS =================
  
   final Rxn<CityModel> selectedCity = Rxn<CityModel>();

  /// ================= INIT =================
  @override
  void onInit() {
    super.onInit();
   
  }
final ImagePicker _picker = ImagePicker();

final Rx<File?> image = Rx<File?>(null);

final firstNameControllerEdite = TextEditingController();
final ShopeNameControllerEdite = TextEditingController();
final DescriptionController = TextEditingController();
final phoneControllerEdite = TextEditingController();
final whatsAppController = TextEditingController();
final instegramController = TextEditingController();
final faceController = TextEditingController();

Future<void> pickImage() async {
  final pickedImage = await _picker.pickImage(source: ImageSource.gallery);
  if (pickedImage != null) {
    image.value = File(pickedImage.path); 
    
  }
}

Future<void> BecameProviderService({
  required String cityId,
  required String sub_category_id,
}) async {
 
  if (cityId.isEmpty) {
    Get.snackbar("Error", "Please select city");
    return;
  }
  if (sub_category_id.isEmpty) {
    Get.snackbar("Error", "Please select sub Category");
    return;
  }
  if (!provider.currentState!.validate()) return;
 
 
  List<Map<dynamic, dynamic>> socialLinks = [];
  if (whatsAppController.text.trim().isNotEmpty) {
    socialLinks.add({
      //'type': 'whatsapp',
      'type': "3" ,
      'value': whatsAppController.text.trim(),
    });
  }
  if (instegramController.text.trim().isNotEmpty) {
    socialLinks.add({
      //'type': 'instagram',
      'type':  "2",
      'value': instegramController.text.trim(),
    });
  }
  if (faceController.text.trim().isNotEmpty) {
    socialLinks.add({
      //'type': 'facebook',
      'type':"1" ,
      'value': faceController.text.trim(),
    });
  }
 
  try {
    isLoading.value = true;

    await _authService.BecameProvider(
      provider_name: firstNameControllerEdite.text.trim(),
      shop_name: ShopeNameControllerEdite.text.trim(),
      sub_category_id: sub_category_id,
      description: DescriptionController.text.trim(),
      social_links: socialLinks,
      cityId: cityId,
      image: image.value, 
    
    );

    Get.back();
    Get.snackbar(
      "Success",
      "ServiceProvider created successfully",
      backgroundColor: AppColors.snackbarColor ,
      colorText: AppColors.textWhite,
    );
  } catch (e) {
    log(e.toString());
    Get.snackbar(
      "Error",
      e.toString(),
      backgroundColor: AppColors.snackbarColorErorr ,
      colorText: AppColors.textWhite ,
    );
  } finally {
    isLoading.value = false;
  }
}

  /// ================= LOGIN =================
  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      final AuthResponse res = await _authService.login(
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!res.verified) {
        Get.to(() => OtpPage(
          number: phoneController.text.trim(),
          purpose: OtpPurpose.verifyAccount,
          ));
      } else {
        Get.offAll(() => SuperScreen());
      }
    } catch (e) {
      _snack("Login Failed",
       e.toString(),
       AppColors.snackbarColorErorr
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= SIGN UP =================
  Future<void> signUp() async {
    if (!signUpFormKey.currentState!.validate()) return;

    if (!agreeToTerms.value) {
      _snack("Error",
       "You must agree to terms",
       AppColors.accentOrange
        );
      return;
    }

    try {
      isLoading.value = true;

      final AuthResponse res = await _authService.register(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        phone: phoneControllerRigister.text.trim(),
        password: passwordControllerRigister.text,
        passwordConfirmation: confirmPasswordControllerRigister.text,
        cityId: selectedCity.value!.id,
      );

      if (!res.verified) {
        Get.to(() => OtpPage(
          number: phoneControllerRigister.text.trim(),
          purpose: OtpPurpose.verifyAccount,
          ));
      } else {
        Get.offAll(() => SuperScreen());
      }
    } catch (e) {
      _snack("Sign Up Failed",
       e.toString(),
       AppColors.snackbarColorErorr
        );
    } finally {
      isLoading.value = false;
    }
  }
  // ===========================================
  
  Future<void> ResetPassword(String phone , String code) async {
  
    try {
      isLoading.value = true;
      final AuthResponse res = await _authService.resetPassword(
        phone: phone ,
        code: code ,
        password : ResetpasswordController.text.trim() ,
        password_confirmation : ConfirmResetPasswordController.text.trim()
      );

     if (res.success) {
      Get.offAll(() => LogIn());
      _snack("Reset Password",
      "successfully" ,
      AppColors.snackbarColor
       );
      log(res.message);
      }else{
        _snack("Reset Password Failed",
         res.message,
        AppColors.snackbarColorErorr
         );

  }
    } catch (e) {
      _snack("Reset Password Failed",
       e.toString(),
      AppColors.snackbarColorErorr
        );
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= TOGGLES =================
  void toggleLoginPassword() => isLoginPasswordHidden.value = !isLoginPasswordHidden.value;

  void toggleSignUpPassword() => isSignUpPasswordHidden.value = !isSignUpPasswordHidden.value;

  void toggleConfirmPassword() => isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;

  void toggleConfirmResetPassword() => isConfirmResetPasswordHidden.value = !isConfirmResetPasswordHidden.value;

  /// ================= SNACK =================
  void _snack(String t, String m, Color c) {
    Get.snackbar(
      t,
      m,
      backgroundColor: c,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
    );
  }
  // ======================= OTP SECTION =======================

final otp1Controller = TextEditingController();
final otp2Controller = TextEditingController();
final otp3Controller = TextEditingController();
final otp4Controller = TextEditingController();

final otpFocus1 = FocusNode();
final otpFocus2 = FocusNode();
final otpFocus3 = FocusNode();
final otpFocus4 = FocusNode();


final otpSeconds = 60.obs;
Timer? _otpTimer;


final isOtpLoading = false.obs;


late String _otpPhone;
late OtpPurpose _otpPurpose;

/// =========================================================

void initOtp({
  required String phone,
  required OtpPurpose purpose,
}) {
  _otpPhone = phone;
  _otpPurpose = purpose;

  clearOtp();
  startOtpTimer();
  otpFocus1.requestFocus();
}

/// =========================================================

void startOtpTimer() {
  _otpTimer?.cancel();
  otpSeconds.value = 60;

  _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (otpSeconds.value > 0) {
      otpSeconds.value--;
    } else {
      timer.cancel();
    }
  });
}

/// =========================================================

String get otpCode =>
    otp1Controller.text +
    otp2Controller.text +
    otp3Controller.text +
    otp4Controller.text;

/// =========================================================

bool get isOtpComplete =>
    otp1Controller.text.isNotEmpty &&
    otp2Controller.text.isNotEmpty &&
    otp3Controller.text.isNotEmpty &&
    otp4Controller.text.isNotEmpty;

/// =========================================================

Future<void> verifyOtp() async {
  if (!isOtpComplete) {
    Get.snackbar("Error", "Please enter the OTP code");
    return;
  }

  try {
    isOtpLoading.value = true;

    await _authService.verifyOtp(
      phone: _otpPhone,
      code: int.parse(otpCode),
      forVerifyAccount:
          _otpPurpose == OtpPurpose.verifyAccount ? 1 : 0,
    );
    // String c = int.parse(otpCode) ;
    String c = otpCode;

   
    if (_otpPurpose == OtpPurpose.verifyAccount) {
      Get.offAll(() => SuperScreen());
    } else {
      Get.to(() =>  Repass(number: _otpPhone, code:c ));
    }
  } catch (e) {
    print(e.toString());
    Get.snackbar("Verification Failed", e.toString());
  } finally {
    isOtpLoading.value = false;
  }
}

/// =========================================================

Future<void> resendOtp() async {
  try {
    await _authService.resendOtp(
      phone: _otpPhone,
     
    );

    startOtpTimer();
    Get.snackbar("Success", "OTP code resent");
  } catch (e) {
    Get.snackbar("Error", e.toString());
  }
}

/// =========================================================

void clearOtp() {
  otp1Controller.clear();
  otp2Controller.clear();
  otp3Controller.clear();
  otp4Controller.clear();
}
// =============================================================
Future<void> sendResetPasswordCode() async { 
  try {
    isLoading.value = true;
    final response = await _authService.sendResetPasswordCode(
      phone: phoneControllerResetPassword.text.trim(),
      );
      if (response['success'] == true) {
        initOtp(
          phone: phoneControllerResetPassword.text.trim(), 
          purpose: OtpPurpose.forgetPassword,
        );
        Get.snackbar("Success", response['message'] ?? "Check your phone",
        backgroundColor:AppColors.snackbarColor, colorText: AppColors.textWhite);
        Get.to(() => OtpPage(
          number: phoneControllerResetPassword.text.trim(),
          purpose: OtpPurpose.forgetPassword,
          ));
        } else {
          Get.snackbar(
            "Error", response['message'] ?? "Something went wrong",
          backgroundColor:AppColors.snackbarColorErorr,
           colorText:AppColors.textWhite
           );
          }
          } catch (e) {
            Get.snackbar("Error", e.toString(),
            backgroundColor:AppColors.snackbarColorErorr,
             colorText:AppColors.textWhite
             );
            } finally {
              isLoading.value = false;
              }
              }
/// =========================================================
/// 
 var logOutLoding = false.obs ;
 var LogOutSuccess = false.obs ;

 Future<void> logout()async{
  try{ 
    logOutLoding.value= true ;
    LogOutSuccess.value = false ;
    bool result = await _authService.logout() ;
    if(result){
       Get.snackbar("log Out" , "Success",backgroundColor:
      AppColors.snackbarColor, 
        colorText:AppColors.textWhite
        );

       Get.off(() => LogIn());
    }
    }catch (e) {
      Get.snackbar("Error", e.toString(),
      backgroundColor: AppColors.snackbarColorErorr,
       colorText:AppColors.textWhite
       );
      } finally {
        logOutLoding.value = false;
         }
         }
 
@override
void onClose() {
  _otpTimer?.cancel();

  otp1Controller.dispose();
  otp2Controller.dispose();
  otp3Controller.dispose();
  otp4Controller.dispose();

  otpFocus1.dispose();
  otpFocus2.dispose();
  otpFocus3.dispose();
  otpFocus4.dispose();

  phoneController.dispose();
  phoneControllerResetPassword.dispose() ;
  phoneControllerRigister.dispose();
  passwordController.dispose();
  passwordControllerRigister.dispose() ;
  firstNameController.dispose();
  lastNameController.dispose();
  confirmPasswordControllerRigister.dispose();
  

  super.onClose();
}

}