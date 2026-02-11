import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/categories/business_logic_layer/catrgoryController.dart';
import 'section_header.dart';



class CategoriesSection extends StatefulWidget {
  final VoidCallback onShowAll;

  const CategoriesSection({
    super.key,
    required this.onShowAll,
  });

  @override
  State<CategoriesSection> createState() => _CategoriesSectionState();
}

class _CategoriesSectionState extends State<CategoriesSection> {
  late final Catrgorycontroller controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(Catrgorycontroller());
    controller.loadCategory(null);
  }
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeader(
          title: "Categories".tr,
          onShowAll: widget.onShowAll,
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 100,
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.catrgories.isEmpty) {
              return  Center(child: Text("No Categories".tr));
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.catrgories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                final cat = controller.catrgories[index];
                final isSelected =
                    controller.selectedCategory.value?.id == cat.id;

                return GestureDetector(
                  onTap: () => controller.ONCategorySelected(cat),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? const Color(0xFFFFF4EC)
                              : Colors.grey.shade100,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accentOrange
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: cat.svgImage != null
                              ? SvgPicture.string(
                                  cat.svgImage!,
                                  width: 30,
                                  height: 30,
                                  colorFilter: ColorFilter.mode(
                                    isSelected
                                        ? AppColors.accentOrange
                                        : Colors.grey.shade600,
                                    BlendMode.srcIn,
                                  ),
                                )
                              : Icon(
                                  Icons.category,
                                  color: isSelected
                                      ? AppColors.accentOrange
                                      : Colors.grey.shade500,
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        cat.name ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? AppColors.accentOrange
                              : Colors.grey,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
