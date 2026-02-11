
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/notifications/business_logic_layer/contrroller.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/widgets/NotificationEmptyState.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/widgets/NotificationListView.dart';


class NotificationsPage extends StatelessWidget {
   NotificationsPage({super.key});
  final NotificationsController controller = Get.put(NotificationsController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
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
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back, color: AppColors.blackIcon),
                ),
                 Text(
                  "Notifications".tr,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Obx(
                  () => CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.white,
                    child: Text(
                      controller.unreadCount.toString(),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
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
                color:AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (controller.notifications.isEmpty) {
                  return NotificationEmptyState();
                }

                return NotificationListView(
                  notifications: 
                  controller.notifications,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}