
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart' show AppImage;
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/featchers/auth/presentation_layer/widgets/otb_box.dart';

class OtpPage extends StatelessWidget {
  final String number;
  final OtpPurpose purpose;
  const OtpPage({super.key, required this.number , required this.purpose,});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    controller.initOtp(
       phone: number,
       purpose: purpose,
);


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
                IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                 Text(
                  "Verify".tr,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Text("Verify2".tr),
                    Text("${number}"),
                  ],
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
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OtpBox(controller: controller.otp1Controller, focusNode: controller.otpFocus1, nextFocusNode: controller.otpFocus2),
                      OtpBox(controller: controller.otp2Controller, focusNode: controller.otpFocus2, nextFocusNode: controller.otpFocus3),
                      OtpBox(controller: controller.otp3Controller, focusNode: controller.otpFocus3, nextFocusNode: controller.otpFocus4),
                      OtpBox(controller: controller.otp4Controller, focusNode: controller.otpFocus4),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Obx(() => Text("00:${controller.otpSeconds.value}")),

                  TextButton(
                    onPressed: controller.resendOtp,
                    child:  Text("Resend Code".tr),
                  ),

                  const SizedBox(height: 30),

                  Obx(() => SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: controller.isOtpLoading.value
                              ? null
                              : controller.verifyOtp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:AppColors.darkGreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                          child: controller.isOtpLoading.value
                              ? const CircularProgressIndicator(color:AppColors.accentOrange)
                              :  Text("VerifyB".tr , style: TextStyle(color:AppColors.textWhite),),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


