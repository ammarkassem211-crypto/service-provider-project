import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';

class Repass extends StatelessWidget {
  final String number;
  final String code ;
  const Repass({super.key , required this.number , required this.code});
  

  @override
  
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    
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
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black)
                  ),
                  child: IconButton(onPressed: () {
                    Navigator.pop(context);
                  }, 
                  icon: Icon(Icons.arrow_back, color:AppColors.blackIcon,)
                  ),
                ),
                Text(
                  "Reset Password".tr,
                  style: TextStyle(
                    color:AppColors.textDark,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,

                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Reset Password2".tr,
                  style: TextStyle(color:AppColors.textDark, fontSize: 14),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              decoration: BoxDecoration(

                color:AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

                child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                      
                        Obx(() => CustomTextField8(
                              hint: "passwordText".tr,
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              isObscure:
                                  controller.isResetPasswordHidden.value,
                              onVisibilityToggle:
                                  controller.toggleConfirmResetPassword,
                              controller: controller.ResetpasswordController,
                              validator: (v) =>
                                  v == null || v.isEmpty
                                      ? "passwordValidator".tr
                                      : null,
                            )),

                        const SizedBox(height: 15),

                      Obx(() => CustomTextField8(
                              hint: "Confirm Password".tr,
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              isObscure:
                                  controller.isConfirmPasswordHidden.value,
                              onVisibilityToggle:
                                  controller.toggleConfirmPassword,
                              controller:
                                  controller.ConfirmResetPasswordController,
                              validator: (v) =>
                                  v == null || v.isEmpty
                                      ? "Confirm password".tr
                                      : null,
                            )),
                         const SizedBox(height: 20),
Obx(() => SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
       
        onPressed: controller.isLoading.value 
            ? null 
            : () => controller.ResetPassword(number, code), 
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: controller.isLoading.value
            ? const CircularProgressIndicator(color:AppColors.accentOrange)
            :  Text(
                "Reset Password".tr,
                style: TextStyle(color:AppColors.textWhite, fontSize: 18),
              ),
      ),
    )),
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