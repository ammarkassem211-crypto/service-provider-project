import 'package:flutter/material.dart';
import 'package:service_provider/featchers/notifications/data_layer/model/NotificationModel.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel item;

  const NotificationCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "—",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Text(
          item.body,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}