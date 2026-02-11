import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/setting/business_logic_layer/settingController.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';

class Changepassword extends StatelessWidget {
  const Changepassword({super.key});

  @override
  Widget build(BuildContext context) {
    final Settingcontroller controller = Get.put(Settingcontroller(), permanent: true);

    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
         
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height * 0.35,
            child: Image.asset(
              AppImage().headerBackGround,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: 30,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black),
                  ),
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back, color:AppColors.blackIcon),
                  ),
                ),
                const SizedBox(height: 10),
                 Text(
                  "Change Password".tr,
                  style: TextStyle(
                    color:AppColors.textDark,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                 Text(
                  "Reset Password2".tr,
                  style: TextStyle(color: AppColors.textDark, fontSize: 14),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              decoration: const BoxDecoration(
                color:AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: controller.FormKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      Obx(() => CustomTextField8(
                            hint: "Old Password".tr,
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            isObscure: controller.isOldPassword.value,
                            onVisibilityToggle:
                                controller.toggleOldPassword,
                            controller:
                                controller.OldPasswordController,
                            validator: (v) =>
                                v == null || v.isEmpty
                                    ? "Old Password required".tr
                                    : null,
                          )),

                      const SizedBox(height: 15),

                      Obx(() => CustomTextField8(
                            hint: "New Password".tr,
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            isObscure:
                                controller.isNewPasswordHidden.value,
                            onVisibilityToggle:
                                controller.toggleNewPassword,
                            controller:
                                controller.NewPasswordController,
                            validator: (v) =>
                                v == null || v.isEmpty
                                    ? "New password required".tr
                                    : null,
                          )),

                      const SizedBox(height: 15),

                      Obx(() => CustomTextField8(
                            hint: "Confirm New Password".tr,
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            isObscure:
                                controller.isConfirmPasswordHidden.value,
                            onVisibilityToggle:
                                controller.toggleConfirmPassword,
                            controller:
                                controller.ConfirmNewPasswordController,
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return "Confirm New password required".tr;
                              }
                              if (v !=
                                  controller
                                      .NewPasswordController.text) {
                                return "Passwords do not match".tr;
                              }
                              return null;
                            },
                          )),

                      const SizedBox(height: 20),

                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: controller.isLoading.value? null: () => controller.changePassword(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColors.darkGreen,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            ),
                            child: controller.isLoading.value
                                ? const CircularProgressIndicator(
                                    color: AppColors.accentOrange,
                                  )
                                :  Text(
                                    "Reset Password".tr,
                                    style: TextStyle(
                                      color: AppColors.textWhite,
                                      fontSize: 18,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

