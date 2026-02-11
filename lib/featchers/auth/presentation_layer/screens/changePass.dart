import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import '../../../../common/widgets/custom_text_field.dart';

class Changepass extends StatelessWidget {
  Changepass({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height * 0.35,
            child: Image.asset(AppImage().headerBackGround, fit: BoxFit.cover),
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
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.blackIcon),
                  ),
                ),
                const SizedBox(height: 10),
                 Text("Forget Password".tr,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                 Text(
                    "Forget Password2".tr,
                    style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              decoration: const BoxDecoration(
                color: AppColors.ContainerColor,
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(35), topRight: Radius.circular(35)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    CustomTextField8(
                      controller: controller.phoneControllerResetPassword,
                      keyboardType: TextInputType.phone,
                      hint: "phoneText".tr,
                      prefixIcon: Icons.phone_in_talk_outlined,
                      hasPrefixDivider: true,
                      prefixText: "+963",
                    ),
                    const SizedBox(height: 20),
                   SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: Obx(() => ElevatedButton(
                      onPressed: controller.isLoading.value? null: () => controller.sendResetPasswordCode(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          ),
                          ),
        child: controller.isLoading.value
            ? const CircularProgressIndicator(
                color: AppColors.accentOrange,
              )
            :  Text(
                "Send Code".tr,
                style: TextStyle(fontSize: 18,
                 color: AppColors.textWhite),
              ),
      )),
),

                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
