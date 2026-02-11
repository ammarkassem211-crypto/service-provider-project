
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/common/widgets/custom_dropdown_field.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';
import 'package:service_provider/featchers/cities&state/business_logic_layer/cities&StateController.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';



class SignUp extends StatelessWidget {
  SignUp({super.key});

  
  final AuthController controller = Get.find<AuthController>();
   final CitiesStateController citiesState = Get.put(CitiesStateController(), tag: UniqueKey().toString());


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
            child: Image.asset(
              AppImage().headerBackGround,
              fit: BoxFit.cover,
            ),
          ),

      
           Positioned(
            top: 60,
            left: 20,
            child: Text(
              "Sign up".tr,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),

        
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              decoration: const BoxDecoration(
                color:AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

          
              child: Obx(() {
                if (controller.isLoading.value 
                   ) {
                  return const Center(child: CircularProgressIndicator());
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(15),
                  child: Form(
                    key: controller.signUpFormKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 10),

                  
                        Row(
                          children: [
                            Expanded(
                              child:
                               CustomTextField8(
                                hint: "First Name".tr,
                                prefixIcon: Icons.person_outline,
                                controller: controller.firstNameController,
                                validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "First Name2".tr
                                        : null,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: CustomTextField8(
                                hint: "Last Name".tr,
                                prefixIcon: Icons.person_outline,
                                controller: controller.lastNameController,
                                validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "Last Name2".tr
                                        : null,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                      
                        CustomTextField8(
                          hint: "phoneText".tr,
                          prefixIcon: Icons.phone_in_talk_outlined,
                          hasPrefixDivider: true,
                          prefixText: "+963",
                          keyboardType: TextInputType.phone,
                          controller: controller.phoneControllerRigister,
                          validator: (v) =>
                              v == null || v.isEmpty
                                  ? "phoneValidator".tr
                                  : null,
                        ),

                        const SizedBox(height: 15),

                        Row(
                          children: [
                            Expanded(
                              child: 
                              Obx(() => CustomDropdownField<StateModel>(
                                    hint: "State".tr,
                                    icon: Icons.public,
                                    
                                    value: citiesState.selectedState.value,
                                    onChanged: citiesState.onStateSelected,
                                    items: citiesState.states.map((state) {
                                      return DropdownMenuItem(
                                        value: state,
                                        child: Text(state.name)
                                        ,);
                                        }).toList(),
                                  )),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: 
                              Obx(() => CustomDropdownField<CityModel>(
                                    hint: "City".tr,
                                    icon: Icons.location_city,
                                    value: citiesState.selectedCity.value,
                                    items: citiesState.cities.map((city) {
                                  return DropdownMenuItem(
                                    value: city,
                                    child: Text(city.name),
                                  );
                                }).toList(),
                                onChanged: (city) {
                                  citiesState.onCitySelected(city);
                                  controller.selectedCity.value = city;
                                  },

                                // onChanged: citiesState.onCitySelected,
                                  )),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                   
                        Obx(() => CustomTextField8(
                              hint: "passwordText".tr,
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              isObscure:
                                  controller.isSignUpPasswordHidden.value,
                              onVisibilityToggle:
                                  controller.toggleSignUpPassword,
                              controller: controller.passwordControllerRigister,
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
                                  controller.confirmPasswordControllerRigister,
                              validator: (v) =>
                                  v == null || v.isEmpty
                                      ? "Confirm password".tr
                                      : null,
                            )),

                        const SizedBox(height: 10),

                      
                        Obx(() => Row(
                          mainAxisAlignment:MainAxisAlignment.center,
                              children: [
                                Checkbox(
                                  value: controller.agreeToTerms.value,
                                  activeColor: AppColors.darkGreen,
                                  onChanged: (v) =>
                                      controller.agreeToTerms.value = v!,
                                ),
                                  Text("I agree with".tr),
                                 Text("terms & policies".tr, style: TextStyle(color:AppColors.accentOrange, decoration: TextDecoration.underline, decorationColor: AppColors.accentOrange)),
                                // Text("I agree with terms & policies".tr),
                              ],
                            )),

                        const SizedBox(height: 20),

                        // ===== BUTTON =====
                        Obx(() => SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton(
                                onPressed: controller.isLoading.value
                                    ? null
                                    : controller.signUp,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.darkGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: controller.isLoading.value
                                    ? const CircularProgressIndicator(
                                        color:AppColors.primaryOrange,
                                      )
                                    :  Text(
                                        "Sign UpB".tr,
                                        style: TextStyle(
                                          color:AppColors.textWhite,
                                          fontSize: 18,
                                        ),
                                      ),
                              ),
                            )),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
