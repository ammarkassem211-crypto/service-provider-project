import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/common/widgets/FilterBottomSheet.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';


class SearchSection extends StatelessWidget {
  final String titlePart1;
  final String highlightedText;
  final String titlePart2;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;

   SearchSection({
    super.key,
    this.titlePart1 = "Let's Find The ",
    this.highlightedText = "Perfect\nService",
    this.titlePart2 = " Expert",
    this.hintText = "Search...",
    this.onChanged,
    this.onFilterTap,
  });
  final ProviderController controller = Get.put(ProviderController());
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style:
                  const TextStyle(fontSize: 24, color: Colors.black87, height: 1.2),
              children: [
                TextSpan(text: "home3".tr),
                TextSpan(
                  text: "home4".tr,
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(text: "home5".tr),
              ],
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: searchController,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: "Search..".tr,
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: IconButton(
                          icon: Icon(Icons.search, color: Colors.grey.shade500),
                         onPressed: () {
                          final query = searchController.text.trim();
                          controller.fetchProviders(name: query.isEmpty ? null : query,);
                          },

                              ),
              //prefixIcon: const Icon(Icons.search, color: Colors.grey),

              suffixIcon: IconButton(
                onPressed:() =>    showModalBottomSheet(
                  context: context,
                  builder: (context) =>  FilterBottomSheet(),
                  ),
                icon: Icon(Icons.tune, color: Colors.grey),
              ),
             
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.orangeAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
