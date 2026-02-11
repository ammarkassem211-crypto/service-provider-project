
import 'package:flutter/material.dart';
//import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/auth/business_logic_layer/auth_controller.dart';
import 'package:service_provider/common/widgets/custom_dropdown_field.dart';
import 'package:service_provider/common/widgets/custom_text_field.dart';
import 'package:service_provider/featchers/categories/business_logic_layer/catrgoryController.dart';
import 'package:service_provider/featchers/categories/data_layer/model/catrgoriesModel.dart';
import 'package:service_provider/featchers/cities&state/business_logic_layer/cities&StateController.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/sub%20Categories/business_logic_layer/SubCategoryController.dart';
import 'package:service_provider/featchers/sub%20Categories/data_layer/model/SubCategoriesModel.dart';

class BecommeProvider extends StatefulWidget {
  const BecommeProvider({super.key});

  @override
  State<BecommeProvider> createState() => _BecommeProviderState();
}

class _BecommeProviderState extends State<BecommeProvider> {
  final CitiesStateController citiesController = Get.put(CitiesStateController());
  final Catrgorycontroller categoryController = Get.put(Catrgorycontroller());
  final Subcategorycontroller subcategoryController = Get.put(Subcategorycontroller());
  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          /// HEADER IMAGE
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black),
                  ),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.blackIcon),
                  ),
                ),
                const SizedBox(height: 10),
                 Text(
                  "Become a Provider".tr,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 Text(
                  "Fill This To Send A Request".tr,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),

        
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.80,
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                color:AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: authController.provider,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () => authController.pickImage(),
                        child: Obx(() => Container(
                              height: 100,
                              width: 140,
                              decoration: BoxDecoration(
                                color:AppColors.inkWellThem,
                                shape: BoxShape.circle,
                              ),
                              child: authController.image.value == null
                                  ? Icon(Icons.camera_alt, size: 40, color:AppColors.camera)
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Image.file(
                                        authController.image.value!,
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
                              hint: "Provider Name".tr,
                              prefixIcon: Icons.person_outline,
                              controller:authController.firstNameControllerEdite,
                              validator: (v) => v == null || v.isEmpty ? "Provvider Name validator".tr : null,
                            ),
                          ),
                          const SizedBox(width: 15),
                           Expanded(
                            child: CustomTextField8(
                              hint: "Shop Name".tr,
                              prefixIcon: Icons.store_outlined,
                              controller:authController.ShopeNameControllerEdite,
                              validator: (v) => v == null || v.isEmpty ? "Shope Required".tr : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      CustomTextField8(
                        hint: "Description...".tr,
                        prefixIcon: Icons.format_list_bulleted,
                        controller: authController.DescriptionController,
                        maxLines: 4,
                        validator: (v) => v == null || v.isEmpty ? "Description Required".tr : null,
                      ),
                      const SizedBox(height: 15),

                   
                      Row(
                        children: [
                          Expanded(
                            child:
                             Obx(() => CustomDropdownField<Catrgoriesmodel>(
                                  hint: "Category".tr,
                                  icon: Icons.grid_view,
                                  value: categoryController.selectedCatrgories.value,
                                  items: categoryController.catrgories
                                      .map((category) => DropdownMenuItem(
                                            value: category,
                                            child: Text(category.name ?? ""),
                                          ))
                                      .toList(),
                                  onChanged: categoryController.onCategoySelected,
                                )),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child:
                             Obx(() => CustomDropdownField<Subcategoriesmodel>(
                              hint: "Sub Category".tr,
                              icon: Icons.grid_view,
                              value: subcategoryController.selectedSubCatrgories.value,
                              items: subcategoryController.Subcatrgories
                                  .map((subcategory) => DropdownMenuItem(
                                        value: subcategory,
                                        child: Text(subcategory.name ?? ""),
                                      ))
                                  .toList(),
                              onChanged: subcategoryController.Subcatrgories.isEmpty
                                  ? null
                                  : subcategoryController.onSubCategotySelected,
                            )),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                    
                       CustomTextField8(
                        hint: "phoneText".tr,
                        hasPrefixDivider: true,
                        prefixIcon: Icons.phone_in_talk_outlined,
                        prefixText: "+963",
                        keyboardType: TextInputType.phone,
                        controller: authController.phoneControllerEdite,
                        validator: (v) => v == null || v.isEmpty ? "phoneValidator".tr : null,
                      ),
                      const SizedBox(height: 15),

                 
                      Row(
                        children: [
                          Expanded(
                            child:
                             Obx(() => CustomDropdownField<StateModel>(
                                  hint: "State".tr,
                                  icon: Icons.public,
                                  value: citiesController.selectedState.value,
                                  items: citiesController.states
                                      .map((state) => DropdownMenuItem(
                                            value: state,
                                            child: Text(state.name),
                                          ))
                                      .toList(),
                                  onChanged: citiesController.onStateSelected,
                                )),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child:
                             Obx(() => CustomDropdownField<CityModel>(
                                  hint: "City".tr,
                                  icon: Icons.location_city,
                                  value: citiesController.selectedCity.value,
                                  items: citiesController.cities
                                      .map((city) => DropdownMenuItem(
                                            value: city,
                                            child: Text(city.name),
                                          ))
                                      .toList(),
                                  onChanged: citiesController.onCitySelected,
                                )),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                     
                      CustomTextField8(
                        hint: "WhatsApp".tr ,
                   
                        prefixIcon: Icons.wechat_sharp,
                        hasPrefixDivider: true,
                        keyboardType: TextInputType.phone,
                        controller: authController.whatsAppController,
                        validator: (v) => v == null || v.isEmpty ? "WhatsApp Required".tr : null,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField8(
                        hint: "Instagram".tr,
                        hasPrefixDivider: true,
                        prefixIcon:  Icons.social_distance,
                        keyboardType: TextInputType.url,
                        controller: authController.instegramController,
                        validator: (v) => v == null || v.isEmpty ? "Instagram Required".tr : null,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField8(
                        hint: "Facebook".tr,
                        hasPrefixDivider: true,
                        prefixIcon: Icons.facebook,
                        keyboardType: TextInputType.url,
                        controller: authController.faceController,
                        validator: (v) => v == null || v.isEmpty ? "Facebook Required".tr : null,
                      ),
                      const SizedBox(height: 20),

                      /// BUTTON TO SEND REQUEST
                      Obx(() => SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: authController.isLoading.value
                                  ? null
                                  : () => authController.BecameProviderService(
                                        cityId: citiesController.selectedCity.value?.id.toString() ?? '',
                                        sub_category_id: subcategoryController.selectedSubCatrgories.value?.id.toString() ?? '',
                                      ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.darkGreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: authController.isLoading.value
                                  ? const CircularProgressIndicator(
                                      color:AppColors.accentOrange,
                                    )
                                  :  Text(
                                      "Send Request".tr,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
