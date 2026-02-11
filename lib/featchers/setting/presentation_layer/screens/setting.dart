import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:service_provider/common/user/logic_layer/userController.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/featchers/auth/presentation_layer/screens/pro.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/PrivacyView.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/aboutUs.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/changePassword.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/contactUs.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/editProfile.dart';
import 'package:service_provider/featchers/setting/presentation_layer/screens/language.dart';
import 'package:service_provider/featchers/setting/presentation_layer/widgets/section_title.dart';
import 'package:service_provider/featchers/setting/presentation_layer/widgets/setting_item.dart';
import 'package:service_provider/featchers/super.dart';

class Setting extends StatefulWidget {
   Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  final Usercontroller usercontroller = Get.find<Usercontroller>();
  final AuthController authController = Get.put(AuthController()) ;

  @override
  void initState() {
    super.initState();
    usercontroller.fetchUser();
  }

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
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Get.off(SuperScreen()),
                  icon: const Icon(Icons.arrow_back, color:AppColors.blackIcon),
                ),
                 Text(
                  "Settings Page".tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark ,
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
            child: Container(
              height: height * 0.85,
              decoration: BoxDecoration(

                color: AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

                child: SingleChildScrollView(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      children: [
                        Obx(() {
                          final user = usercontroller.u.value!;
                          return Column(
                          children: [
                       Stack(
                         alignment: Alignment.topCenter,
                             children: [
                                  Container(
                                           height: 100,
                                   ),
                                Container(
                                padding:  EdgeInsets.all(4),
                                     decoration:  BoxDecoration(
                                      color: AppColors.ContainerColor ,
                                        shape: BoxShape.circle,
                                    ),
                                         child:  CircleAvatar(
                                                   radius: 50,
                                                    backgroundImage: user.image != null ? NetworkImage(user.image!) : null, 
                                                    child: user.image == null ? Icon(Icons.person, size: 20, color: Colors.black): null,
                                                 
                                       ),
                                 ),
                                       ],
                                   ),
                       Text(
                       user.firstName ?? 'home1'.tr,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                       Text(
                       user.city?.name ?? 'home2'.tr, 
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      ]
                    );
                },),
                        
                      const SizedBox(height: 15),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Editprofile(),));
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE09E5F)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                        ),
                        child:  Text("Edit Profile".tr, style: TextStyle(color: Color(0xFFE09E5F))),
                      ),
                      
                      const SizedBox(height: 30),
                    
                      SectionTitle(title: "About The App".tr),
                      SettingItem(
                        icon: Icons.description_outlined,
                        title: "Privacy Policy".tr,
                        onTap: () {

                        Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyView()));
                        },
                      ),
                      SettingItem(
                        icon: Icons.people_outline,
                        title: "Become a Provider".tr,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => BecommeProvider()));
                        },
                      ),
                   SettingItem(
                        icon: Icons.headset_mic_outlined,
                        title: "Contact Us".tr,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>Contactus()));
                        },
                      ),
                    SettingItem(
                        icon: Icons.info_outline,
                        title: "About Us".tr,
                        onTap: () {
                          showModalBottomSheet(
                                    
                                      context: context,
                                      builder: (context) =>  Aboutus(),
                                   );
                        },
                      ),
                      
                      const Divider(indent: 20, endIndent: 20),

                      SectionTitle(title: "Settings".tr),
                   SettingItem(
                        icon: Icons.chat_bubble_outline,
                        title: "Language".tr,
                        trailingText: "",
                        onTap: () {
                          showModalBottomSheet(
                                      context: context,
                                      builder: (context) =>  Language(),
                                   );
                        },
                      ),
                     SettingItem(
                        icon: Icons.lock_outline,
                        title: "Change Password".tr,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Changepassword(),));
                        },
                      ),

                      const SizedBox(height: 20),
                      Padding(
                        padding:  EdgeInsets.all(5.0),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              authController.logout();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1B2612),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            child:  Text("Log out".tr, style: TextStyle(color:AppColors.textWhite, fontSize: 16)),
                          ),

                        ),
                      ),
                      SizedBox(height: 85,)
                      ]
                    
                    )
                    ),
                ),
            ),
        ]
      )
    );
  }
}


