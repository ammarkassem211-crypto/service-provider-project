import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/common/user/logic_layer/userController.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';

class HomeHeader extends StatefulWidget {
 
   HomeHeader({
    super.key,
    
    
  });

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  final Usercontroller usercontroller = Get.put(Usercontroller());

  @override
  void initState() {
    super.initState();
    usercontroller.fetchUser();
  }
   @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Obx(() {
      
        if (usercontroller.u.value == null) {
          return const Center(child: CircularProgressIndicator());
     
        }
        
        final user = usercontroller.u.value!;

        return Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: user.image != null
                  ? NetworkImage(user.image!)
                  : null, 
              child: user.image == null
                  ? Icon(Icons.person, size: 20, color: Colors.black)
                  : null,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.firstName ?? 'home1'.tr,
               
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  user.city?.name ?? 'home2'.tr, 
            
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Spacer() ,
            InkWell(onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsPage(),));
            },
            child:SvgPicture.asset("asset/icons/bell-notification-social-media (3) 1 (1).svg")  ,
            ),
          
          ],
        );
      }),
    );
  }
}

