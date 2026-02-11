
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/common/widgets/custom_dropdown_field.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';
import 'package:service_provider/featchers/cities&state/business_logic_layer/cities&StateController.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/setting/business_logic_layer/settingController.dart';

class Editprofile extends StatelessWidget {
   Editprofile({super.key});
  final CitiesStateController citiesState = Get.put(CitiesStateController(), tag: UniqueKey().toString());


  @override
  Widget build(BuildContext context) {
    final settingController = Get.put(Settingcontroller());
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color:AppColors.textDark),
                  ),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color:AppColors.blackIcon),
                  ),
                ),
                Text(
                  "Edit Profile".tr,
                  style: TextStyle(
                    color:AppColors.textDark,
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
            child: Container(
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
                  key: settingController.EditKey,
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    InkWell(
                      onTap: () => settingController.pickImage(),
                      child: Obx(() => Container(
                            height: 100,
                            width: 160,
                            decoration: BoxDecoration(
                              color:  AppColors.ContainerColor,
                              shape: BoxShape.circle,
                            ),
                            child: settingController.image.value == null
                                ? Icon(Icons.camera_alt, size: 40, color: AppColors.primaryOrange)
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: Image.file(
                                      settingController.image.value!,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                          )),
                    ),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField8(
                            hint: "First Name".tr,
                            prefixIcon: Icons.person_outline,
                            controller: settingController.firstNameControllerEdite,
                             validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "First Name".tr
                                        : null,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: CustomTextField8(
                            hint: "Last Name".tr,
                            prefixIcon: Icons.person_outline,
                            controller: settingController.lastNameControllerEdite,
                            validator: (v) =>
                                    v == null || v.isEmpty
                                        ? "Last Name".tr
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
                      controller: settingController.phoneControllerEdite,
                       validator: (v) =>
                            v == null || v.isEmpty ? "phoneValidator".tr : null,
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
                                onChanged: citiesState.onCitySelected,
                              )),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    Obx(() => SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: settingController.isLoading.value
                                ? null
                                : () => settingController.saveProfile(
                                      cityId: citiesState.selectedCity.value?.id.toString() ?? '',
                                    ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.darkGreen,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: settingController.isLoading.value
                                ? CircularProgressIndicator(color: AppColors.primaryOrange)
                                :  Text(
                                    "Save".tr,
                                    style: TextStyle(fontSize: 18, color: Colors.white),
                                  ),
                          ),
                        )),
                  ],
                  )
                ),
              ),
            ),
          ),
        ],
      
      ),
    );
  }
}
