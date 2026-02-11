import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_provider/common/widgets/custom_dropdown_field.dart';
import 'package:service_provider/featchers/categories/business_logic_layer/catrgoryController.dart';
import 'package:service_provider/featchers/categories/data_layer/model/catrgoriesModel.dart';
import 'package:service_provider/featchers/cities&state/business_logic_layer/cities&StateController.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';
import 'package:service_provider/featchers/sub%20Categories/business_logic_layer/SubCategoryController.dart';
import 'package:service_provider/featchers/sub%20Categories/data_layer/model/SubCategoriesModel.dart';
import 'package:service_provider/featchers/tags/business_logic_layer/TagsController.dart';
import 'package:service_provider/featchers/tags/data_layer/model/tagsModel.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {

  final Catrgorycontroller categoryController = Get.put(Catrgorycontroller());
  final Subcategorycontroller subcategoryController = Get.put(Subcategorycontroller());
  final CitiesStateController citiesController = Get.put(CitiesStateController());
  final ProviderController providerController = Get.put(ProviderController());
  final Tagscontroller tagscontroller = Get.put(Tagscontroller());

  void resetFilters() {
    categoryController.selectedCatrgories.value = null;
    subcategoryController.selectedSubCatrgories.value = null;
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
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [

            /// HEADER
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

            /// CATEGORY + SUBCATEGORY
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Category".tr, style: GoogleFonts.poppins(fontSize: 14)),
                      Obx(() => CustomDropdownField<Catrgoriesmodel>(
                        hint: "Category".tr,
                        icon: Icons.grid_view,
                        value: categoryController.catrgories
                                .contains(categoryController.selectedCatrgories.value)
                            ? categoryController.selectedCatrgories.value
                            : null,
                        items: categoryController.catrgories
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c.name ?? ""),
                                ))
                            .toList(),
                        onChanged: categoryController.onCategoySelected,
                      )),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Sub Category".tr, style: GoogleFonts.poppins(fontSize: 14)),
                      Obx(() => CustomDropdownField<Subcategoriesmodel>(
                        hint: "Sub Category".tr,
                        icon: Icons.grid_view,
                        value: subcategoryController.Subcatrgories
                                .contains(subcategoryController.selectedSubCatrgories.value)
                            ? subcategoryController.selectedSubCatrgories.value
                            : null,
                        items: subcategoryController.Subcatrgories
                            .map((s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(s.name ?? ""),
                                ))
                            .toList(),
                        onChanged: subcategoryController.Subcatrgories.isEmpty
                            ? null
                            : subcategoryController.onSubCategotySelected,
                      )),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            /// STATE + CITY
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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

            /// TAGS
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

            /// APPLY BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4C5B2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
               onPressed: () {
  providerController.fetchProviders(
    categoryId: categoryController.selectedCatrgories.value?.id,
    subCategoryId: subcategoryController.selectedSubCatrgories.value?.id,
    cityId: citiesController.selectedCity.value?.id,
    tagId: tagscontroller.selectedTags.value?.id,
  );

  Navigator.pop(context);
},

                child:  Text(
                  "Apply Filters".tr,
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
