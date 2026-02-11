import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/show.dart';

class CustomTabWidget extends StatelessWidget {
  final String title;
  final int index;
  final ProviderControllersh controller;

  const CustomTabWidget({
    Key? key,
    required this.title,
    required this.index,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        final isSelected = controller.selectedTab.value == index;

        return GestureDetector(
          onTap: () => controller.changeTab(index),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.orange
                  : const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                title,
                style: TextStyle(
                  color:
                      isSelected ? Colors.white : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
