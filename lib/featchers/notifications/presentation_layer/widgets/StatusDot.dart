import 'package:flutter/material.dart';
import 'package:service_provider/core/const/appcolors.dart';


class StatusDot extends StatelessWidget {
  final bool isUnread;

  const StatusDot({
    super.key,
    required this.isUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isUnread ? AppColors.accentOrange : Colors.grey.shade400,
      ),
    );
  }
}