import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_provider/common/widgets/custom_dropdown_field.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/categories/business_logic_layer/catrgoryController.dart';
import 'package:service_provider/featchers/cities&state/business_logic_layer/cities&StateController.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';
import 'package:service_provider/featchers/sub%20Categories/business_logic_layer/SubCategoryController.dart';
import 'package:service_provider/featchers/tags/business_logic_layer/TagsController.dart';
import 'package:service_provider/featchers/tags/data_layer/model/tagsModel.dart';

class Filter extends StatefulWidget {
  int?  catId ;
   Filter({super.key ,  this.catId});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
   final Catrgorycontroller categoryController = Get.find();
  final Subcategorycontroller subcategoryController = Get.put(Subcategorycontroller());
   final CitiesStateController citiesController = Get.put(CitiesStateController());
  final ProviderController providerController = Get.put(ProviderController());
  final Tagscontroller tagscontroller = Get.put(Tagscontroller());

  void resetFilters() {
    citiesController.selectedState.value = null;
    citiesController.selectedCity.value = null;
    tagscontroller.selectedTags.value = null;
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.55,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color:AppColors.ContainerColor ,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [

            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    "Filters".tr,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: resetFilters,
                  child:  Text("Reset".tr, style: TextStyle(color: Colors.red)),
                ),
              ],
            ),

            const SizedBox(height: 25),
             Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text("State".tr, style: GoogleFonts.poppins(fontSize: 14)),
                      Obx(() => CustomDropdownField<StateModel>(
                        hint: "State".tr,
                        icon: Icons.public,
                        value: citiesController.states
                                .contains(citiesController.selectedState.value)
                            ? citiesController.selectedState.value
                            : null,
                        items: citiesController.states
                            .map((s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(s.name),
                                ))
                            .toList(),
                        onChanged: citiesController.onStateSelected,
                      )),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("City".tr, style: GoogleFonts.poppins(fontSize: 14)),
                      Obx(() => CustomDropdownField<CityModel>(
                        hint: "City".tr,
                        icon: Icons.location_city,
                        value: citiesController.cities
                                .contains(citiesController.selectedCity.value)
                            ? citiesController.selectedCity.value
                            : null,
                        items: citiesController.cities
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c.name),
                                ))
                            .toList(),
                        onChanged: citiesController.onCitySelected,
                      )),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Tags".tr, style: GoogleFonts.poppins(fontSize: 18)),
                Obx(() => CustomDropdownField<Tagsmodel>(
                  hint: "None",
                  icon: Icons.sell,
                  value: tagscontroller.Tags
                          .contains(tagscontroller.selectedTags.value)
                      ? tagscontroller.selectedTags.value
                      : null,
                  items: tagscontroller.Tags
                      .map((t) => DropdownMenuItem(
                            value: t,
                            child: Text(t.name ?? ""),
                          ))
                      .toList(),
                  onChanged: tagscontroller.ONTagsSelected,
                )),
              ],
            ),

            const SizedBox(height: 15),

          
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
               onPressed: () {
  providerController.fetchProviders(
    categoryId: widget.catId ,
    //subCategoryId: subcategoryController.selectedSubCatrgories.value?.id,
    cityId: citiesController.selectedCity.value?.id,
    tagId: tagscontroller.selectedTags.value?.id,
  );

  Navigator.pop(context);
},

                child:  Text(
                  "Apply Filters".tr,
                  style: TextStyle(fontSize: 16, color:AppColors.textWhite),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
  
