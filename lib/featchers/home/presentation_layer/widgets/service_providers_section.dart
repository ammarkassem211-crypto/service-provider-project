import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';
import 'package:service_provider/featchers/provider/presentation_layer/screens/ServiceDetailsPage.dart';
import 'section_header.dart';

class ServiceProvidersSection extends StatefulWidget {
  final VoidCallback onShowAll;

  ServiceProvidersSection({
    super.key,
    required this.onShowAll,
  });

  @override
  State<ServiceProvidersSection> createState() => _ServiceProvidersSectionState();
}

class _ServiceProvidersSectionState extends State<ServiceProvidersSection> {
  final ProviderController controller = Get.put(ProviderController());
  
  @override
  void initState() {
    super.initState();
    controller.fetchProviders();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
       
        SectionHeader(title: "Service Provider".tr, onShowAll: widget.onShowAll),
        const SizedBox(height: 15),
        
        SizedBox(
          height: 250,
          
          child: Obx(() {
           
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.providers.length,
              separatorBuilder: (_, __) => const SizedBox(width: 15),
              itemBuilder: (context, index) {
                final provider = controller.providers[index];
                return _buildProviderCard(provider);
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildProviderCard(ProviderModel provider) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ServiceDetailsPage(id:provider.id ,),));
      },
      child: Container(
      width: 200,
      decoration: BoxDecoration(
        color:AppColors.ContainerColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade500),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5, 
            offset: const Offset(0, 3)
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              child: provider.mainImage?.originalUrl != null
                  ? Image.network(
                    
                     provider.mainImage!.originalUrl! ,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (c, o, s) => Container(
                        color: Colors.grey.shade300, 
                        child: const Icon(Icons.image, color: Colors.grey)
                      ),
                    )
                  : Container(
                      color: Colors.grey.shade300,
                      width: double.infinity,
                      child:  Icon(Icons.person, color:AppColors.IconSearch),
                    ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        provider.providerName ?? "No Name",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    const CircleAvatar(
                      radius: 12,
                      backgroundColor: AppColors.primaryOrange , 
                      child: Icon(Icons.arrow_forward_ios, size: 10, color: Colors.white),
                    )
                  ],
                ),
                const SizedBox(height: 5),
                
              
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(
                      "${provider.views ?? 0} Views",
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                
                
                if (provider.tags != null)
                  SingleChildScrollView(
                  
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: provider.tags!.take(2).map((tag) => Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: _buildTag(tag.name ?? ""),
                      )).toList(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
    );

  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        "# ${text}", 
        style: TextStyle(fontSize: 10, color: AppColors.tagText, fontWeight: FontWeight.w500)
      ),
    );
  }
}
