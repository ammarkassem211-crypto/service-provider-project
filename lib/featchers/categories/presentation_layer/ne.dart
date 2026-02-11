import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/categories/presentation_layer/filter.dart';
import 'package:service_provider/featchers/categories/presentation_layer/widget/safeSvg.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';
import 'package:service_provider/featchers/provider/presentation_layer/screens/ServiceDetailsPage.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/provider_card.dart';
import 'package:service_provider/featchers/sub%20Categories/business_logic_layer/SubCategoryController.dart';

class Ne extends StatefulWidget {
  final int categoryId;
  final String Name ;
  const Ne({super.key, required this.categoryId , required this.Name});

  @override
  State<Ne> createState() => _NeState();
}

class _NeState extends State<Ne> {
  late final Subcategorycontroller subcategorycontroller;
  late final ProviderController providerController;
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    subcategorycontroller = Get.put(Subcategorycontroller(), permanent: false);
    providerController = Get.put(ProviderController(), permanent: false);

    subcategorycontroller.loadSubCategory(categoryId: widget.categoryId);
   WidgetsBinding.instance.addPostFrameCallback((_) {
    providerController.fetchProviders(
      categoryId: widget.categoryId,
    );
  });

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
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color:AppColors.blackIcon),
                ),
                Text(widget.Name ,
                  style: const TextStyle(
                    color:AppColors.textDark,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                 ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NotificationsPage(),
                      ),
                    );
                  },
                  child: SvgPicture.asset(
                    "asset/icons/bell-notification-social-media (3) 1 (1).svg",
                    height: 22,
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
              decoration: BoxDecoration(
                color:AppColors.ContainerColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
                border: Border.all(color: Colors.grey),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                 
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color:AppColors.ContainerColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color:AppColors.ContainerColor ,
                       borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade300),
                         boxShadow: [
                            BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                  blurRadius: 10,
                                    offset: const Offset(0, 5),
                                      )
                                       ],
                                       ),
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText: "Search..".tr,
                             prefixIcon: IconButton(
                            icon: Icon(Icons.search, color: AppColors.IconSearch),
                           onPressed: () {
                            final query = searchController.text.trim();
                            providerController.fetchProviders(name: query.isEmpty ? null : query,);
                            },
                                ),
                            suffixIcon: IconButton(
                                        onPressed:() =>  
                                          showModalBottomSheet(
                                          context: context,
                                          builder: (context) =>  Filter(catId: widget.categoryId),
                                          ),
                                        icon: Icon(Icons.tune, color:AppColors.IconSearch),
                                      ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 100,
                      child: Obx(() {
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          itemCount:
                              subcategorycontroller.Subcatrgories.length,
                          itemBuilder: (context, index) {
                            final subCat =
                                subcategorycontroller.Subcatrgories[index];

                            final isSelected =
                                subcategorycontroller
                                        .selectedSubCatrgories.value
                                        ?.id ==
                                    subCat.id;

                            return InkWell(
                              onTap: () {
                                if (providerController.isLoading.value) {
                                  return;
                                }

                                subcategorycontroller
                                    .selectedSubCatrgories.value = subCat;

                                providerController.fetchProviders(
                                  subCategoryId: subCat.id!,
                                );
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Column(
                                  children: [
                                    AnimatedContainer(
                                      duration: const Duration(
                                          milliseconds: 250),
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? const Color(0xFFFFF4EC)
                                            : Colors.grey.shade50,
                                        border: Border.all(
                                          color: isSelected
                                              ? AppColors.accentOrange
                                              : Colors.transparent,
                                          width: 2,
                                        ),
                                      ),
                                      child: Center(
                                        child: SafeSvg(
                                       svg:    subCat.svg_image,
                                      isSelected:     isSelected,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      subCat.name ?? '',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isSelected
                                            ? AppColors.accentOrange
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),

                    const SizedBox(height: 20),

                    Obx(() {
                      if (providerController.isLoading.value) {
                        return const Padding(
                          padding: EdgeInsets.all(20),
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (providerController.providers.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            subcategorycontroller
                                        .selectedSubCatrgories.value ==
                                    null
                                ? "selectCategory".tr
                                : "No Categories".tr,
                          ),
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        itemCount:
                            providerController.providers.length,
                        itemBuilder: (context, index) {
                          final provider =
                              providerController.providers[index];

                          return ProviderCard(
                            provider: provider,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ServiceDetailsPage(
                                    id: provider.id,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}