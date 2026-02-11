
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/setting/business_logic_layer/PrivacyController.dart';
import 'package:service_provider/featchers/setting/presentation_layer/widgets/PrivacyItem.dart';


class PrivacyView extends StatelessWidget {
   PrivacyView({super.key});
  final PrivacyController controller = Get.put(PrivacyController());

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
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color:AppColors.blackIcon),
                ),
                 Text(
                  "Privacy Policy".tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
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
              height: height * 0.88,
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                color:AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                child: 
                Obx(
  () => ListView.builder(
    padding: EdgeInsets.all(20),
    itemCount: controller.privacyList.length,
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemBuilder: (context, index) {
      final item = controller.privacyList[index];
      return PrivacyItem(
        title: item["title"]!,
        description: item["description"]!,
      );
    },
  ),
),
              ),
                 
      ),
            )
          
        ]
      )
    );
  }
}
