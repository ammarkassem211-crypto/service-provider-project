import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/setting/business_logic_layer/settingController.dart';

class Contactus extends StatelessWidget {
  Contactus({super.key});
  final Settingcontroller controller = Get.put(Settingcontroller());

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
            top: 40,
            left: 20,
            right: 40,
            child: Row(
                spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  "Contact Us".tr,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,

                  ),
                ),
              InkWell(onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsPage(),));
            },
            child:SvgPicture.asset("asset/icons/bell-notification-social-media (3) 1 (1).svg")  ,
            ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child:
             Container(
              height: height * 0.80,  
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(

                color: AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                  key: controller.contactsFormKey,
                   child:  Column(
                      children: [
                        const SizedBox(height: 10),
                         CustomTextField8(
                                hint: "First Name".tr,
                                prefixIcon: Icons.person_outline,
                                controller: controller.firstNameController,
                                validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "First Name".tr
                                        : null,
                              ),
                            
                            const SizedBox(height: 15),
                             CustomTextField8(
                                hint: "Last Name".tr,
                                prefixIcon: Icons.person_outline,
                                controller: controller.lastNameController,
                                validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "Last Name".tr
                                        : null,
                              ),
                            const SizedBox(height: 15),
                            CustomTextField8(
                                      hint: "phoneText".tr,
                                      prefixIcon: Icons.phone_in_talk_outlined,
                                      hasPrefixDivider: true,
                                      prefixText: "+963",
                                      keyboardType: TextInputType.phone,
                                      controller: controller.phoneController,
                                      validator: (v) =>
                            v == null || v.isEmpty ? "phoneValidator".tr : null,
                      ),
                        
                        const SizedBox(height: 15),
                        CustomTextField8(
                          controller: controller.massege,
                            hint:  "Description...".tr, 
                            prefixIcon: Icons.format_list_bulleted ,
                            maxLines: 4,
                            keyboardType: TextInputType.text,
                            validator: (v) =>
                            v == null || v.isEmpty ? "Description Required".tr : null,
                      ),
                            
                            const SizedBox(height: 10),
                         Obx(() => SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.Contactus,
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
                                        color:AppColors.accentOrange,
                                      ),
                                    )
                                  :  Text(
                                      "Send".tr,
                                      style: TextStyle(
                                          fontSize: 18, color: AppColors.textWhite),
                                    ),
                            ),
                          )),

                      ]
                    ),
                    )
              )
            )
          )
        ]
      )
    );
  }
}