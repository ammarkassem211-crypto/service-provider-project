import 'package:flutter/material.dart';
import 'package:get/get.dart'; 

class NotificationEmptyState extends StatelessWidget {
  const NotificationEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("asset/images/not.png"),
            
            // Icon(Icons.folder_open, size: 120, color: Colors.orange),
            const SizedBox(height: 24),
            Text(
              "No Messages Yet".tr,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Notifications2".tr,
              // "You don’t have any new updates right now.\nWe’ll notify you when there’s something important.",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}