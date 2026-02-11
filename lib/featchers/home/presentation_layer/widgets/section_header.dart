import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onShowAll;

  const SectionHeader({
    super.key,
    required this.title,
    required this.onShowAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          GestureDetector(
            onTap: onShowAll,
            child:  Text(
              "Show All".tr,
              style: TextStyle(color: AppColors.accentOrange),
            ),
          ),
        ],
      ),
    );
  }
}
