import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/SocialButtonsWidget.dart';

class DetailsTabWidget extends StatefulWidget {
  final ProviderModel service;
  final dynamic controller;

  const DetailsTabWidget({
    Key? key,
    required this.service,
    required this.controller,
  }) : super(key: key);

  @override
  State<DetailsTabWidget> createState() => _DetailsTabWidgetState();
}

class _DetailsTabWidgetState extends State<DetailsTabWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Details".tr,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          widget.service.description ?? "No description avalilable".tr,
          style: const TextStyle(color: Colors.grey, height: 1.5),
        ),
        const SizedBox(height: 20),

        if (widget.service.tags != null && widget.service.tags!.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.service.tags!.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "# ${tag.name ?? ""}",
                  style: const TextStyle(
                      color: Colors.orange, fontSize: 12),
                ),
              );
            }).toList(),
          ),

        const SizedBox(height: 25),

        SocialButtonsWidget(
          controller: widget.controller,
         links: widget.service.socialLinks ?? <SocialLinks>[],
        )
      ],
    );
  }
}
