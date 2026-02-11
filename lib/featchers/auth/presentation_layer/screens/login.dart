
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/changePass.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/pro.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/signUp.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';


class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  late final AuthController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AuthController(), permanent: true);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
     // backgroundColor: Colors.transparent,
      body: Stack(
        children: [

          /// ===== HEADER =====
          Positioned(
            top: -30,
            left: -7,
            right: 0,
            height: height * 0.35,

              child: Image.asset(
              AppImage().headerBackGround,
              fit: BoxFit.cover,
              //color: Colors.blue.withOpacity(0.01),
            ) ,
           
          ),

          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                 // "Log in to your Account",
                 "logIn".tr ,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold , color:AppColors.textDark) ,
                ),
                SizedBox(height: 10),
                Text(
                  //"Welcome back! Log in to continue",
                  "logIn2".tr ,
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              decoration: const BoxDecoration(
                color: AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: 
                Form(
                  key: controller.loginFormKey,
                  child: Column(
                    children: [

                      const SizedBox(height: 20),
                      CustomTextField8(
                        controller: controller.phoneController,
                        hint: "phoneText".tr ,
                        prefixIcon: Icons.phone_in_talk_outlined,
                        hasPrefixDivider: true,
                        prefixText: "+963",
                        keyboardType: TextInputType.phone,
                        validator: (v) =>
                            v == null || v.isEmpty ? "phoneValidator".tr : null,
                      ),

                      const SizedBox(height: 20),
                      Obx(() => CustomTextField8(
                            controller: controller.passwordController,
                            hint: "passwordText".tr ,
                           // "Write Password...",
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            isObscure: controller.isLoginPasswordHidden.value,
                            onVisibilityToggle: controller.toggleLoginPassword,
                            validator: (v) =>
                                v == null || v.isEmpty ? "passwordValidator".tr : null,
                          )),

                      const SizedBox(height: 30),
                      Obx(() => SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.darkGreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: controller.isLoading.value
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColors.primaryOrange,
                                      ),
                                    )
                                  :  Text(
                                      "logInButton".tr,
                                      style: TextStyle(
                                          fontSize: 18, color: AppColors.textWhite),
                                    ),
                            ),
                          )),

                      const SizedBox(height: 20),

                      Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                               Navigator.push(context, MaterialPageRoute(builder: (context) => Changepass(),));
                            },
                            child:  Text(
                              "ForgotPassword?".tr,
                              style: TextStyle(color:AppColors.accentOrange),
                            ),
                          ),
                        ),
                        
                        Row(
                          children: [
                            Expanded(child: Divider(color: AppColors.dividerthem)),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),

                              child: Text("Guest".tr, 
                                  style: TextStyle(color: AppColors.dividerthem)),
                            ),
                            Expanded(child: Divider(color: AppColors.dividerthem)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => BecommeProvider(),));
                              
                             //  Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.accentOrange),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child:  Text(
                              "Become a Provider".tr,
                              style: TextStyle(fontSize: 18, color:AppColors.accentOrange),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                                                Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             Text("Don't have an account ?".tr, style: TextStyle(color: Colors.grey)),
                            GestureDetector(
                              onTap: () {
                                 Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp(),));
                               // Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
                              },
                              child:  Text(
                                "Click here".tr,
                                style: TextStyle(
                                  color: AppColors.primaryOrange,
                                  decoration: TextDecoration.underline,

                                  decorationColor:AppColors.primaryOrange
                                ),
                              ),
                            ),
                  ],
                                                ),
                  ]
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
