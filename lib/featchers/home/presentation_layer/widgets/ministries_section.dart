import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/entities/business_logic_layer/govermentController.dart';
import 'package:service_provider/featchers/entities/presentation_layer/widgets/e.dart';


class MinistriesSection extends StatefulWidget {
  MinistriesSection({super.key});

  @override
  State<MinistriesSection> createState() => _MinistriesSectionState();
}

class _MinistriesSectionState extends State<MinistriesSection> {
  final Govermentcontroller govermentcontroller = Get.put(Govermentcontroller());

  @override
  void initState() {
    super.initState();
    govermentcontroller.fetchGoverments(null);
 
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: Obx(() {
        if (govermentcontroller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: govermentcontroller.Goverment.length,
          separatorBuilder: (_, __) => const SizedBox(width: 15),
          itemBuilder: (context, index) {
            final item = govermentcontroller.Goverment[index];
            return InkWell(
              onTap: () => showModalBottomSheet(
                context: context,
                builder: (context) => E(
                  socialLinks:item.socialLinks !,
                  governmentName: item.name!,
                ),
              ),
              child: Container(
                width: 160,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF435334),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    SvgPicture.string(
                      item.svg_image!,
                      color: Colors.white,
                      width: 28,
                      height: 28,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.name!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
