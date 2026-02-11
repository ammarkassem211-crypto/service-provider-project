import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/data_layer/model/authModel.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/login.dart';
import 'package:service_provider/featchers/setting/data_layer/services/settingService.dart';
import 'package:service_provider/featchers/super.dart';

class Settingcontroller extends GetxController{

  final Settingservice _SettingService = Settingservice() ;
  // ========================================================
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final massege = TextEditingController() ;
  final phoneController = TextEditingController();
  final contactsFormKey = GlobalKey<FormState>();

  // =========================================================
  final OldPasswordController = TextEditingController() ;
  final NewPasswordController = TextEditingController();
  final ConfirmNewPasswordController = TextEditingController();
  final FormKey = GlobalKey<FormState>();
  final isConfirmPasswordHidden = true.obs;
  final isOldPassword = true.obs ;
  final isNewPasswordHidden = true.obs ;
  void toggleOldPassword() =>
    isOldPassword.value = !isOldPassword.value;

void toggleNewPassword() =>
    isNewPasswordHidden.value = !isNewPasswordHidden.value;

void toggleConfirmPassword() =>
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;

  // ============================================================
  final ImagePicker _picker = ImagePicker();

 
  final Rx<File?> image = Rx<File?>(null);

  final EditKey = GlobalKey<FormState>();
  final firstNameControllerEdite = TextEditingController();
  final lastNameControllerEdite = TextEditingController();
  final phoneControllerEdite = TextEditingController();
// =======================================================

  final isLoading = false.obs;

  Future<void> Contactus() async {
    if (!contactsFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      final AuthResponse res = await _SettingService.ContactUs(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        message: massege.text.trim(),
        phone: phoneController.text.trim(),
      );
        Get.offAll(() => SuperScreen());
        Get.snackbar(
          'Contact Us',
          'Success',
          backgroundColor:AppColors.snackbarColor,
          colorText: AppColors.textWhite,
        );
      
    } catch (e) {
      Get.snackbar("Contact us Failed", e.toString(),backgroundColor: AppColors.snackbarColorErorr);
    } finally {
      isLoading.value = false;
    }
  }
// ===================================================

    Future<void> changePassword() async {
    if (!FormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      await _SettingService.changePassword(
        oldPassword: OldPasswordController.text.trim(),
        newPassword: NewPasswordController.text.trim(),
        confirmPassword: ConfirmNewPasswordController.text.trim(),
      );

      Get.offAll(() => LogIn());

      Get.snackbar(
        'Change Password successfully',
        'Please log back into your account',
        backgroundColor:AppColors.snackbarColor,
        colorText:AppColors.textWhite,
      );
    } catch (e) {
      Get.snackbar(
        'Change Password Failed',
        e.toString(),
        backgroundColor:AppColors.snackbarColorErorr,
        colorText:AppColors.textWhite
      );
    } finally {
      isLoading.value = false;
    }
  }
  // ======================================================
    Future<void> pickImage() async {
    final pickedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      image.value = File(pickedImage.path);
    }
  }

  Future<void> saveProfile({
    required String cityId,
  }) async {
    if (cityId.isEmpty || !EditKey.currentState!.validate()) {
      Get.snackbar("Error", "Please select city");
      return;
    }

    try {
      isLoading.value = true;

      await _SettingService.updateProfile(
        firstName: firstNameControllerEdite.text.trim(),
        lastName: lastNameControllerEdite.text.trim(),
        phone: phoneControllerEdite.text.trim(),
        cityId: cityId,
        image: image.value,
      );

      Get.back();
      Get.snackbar(
        "Success",
        "Profile updated successfully",
        backgroundColor:AppColors.snackbarColor,
        colorText:AppColors.textWhite,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor:AppColors.snackbarColorErorr ,
        colorText:AppColors.textWhite ,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    OldPasswordController.dispose();
    NewPasswordController.dispose();
    ConfirmNewPasswordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
 
  

