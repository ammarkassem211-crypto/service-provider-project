import 'package:flutter/material.dart';
import 'package:service_provider/featchers/notifications/data_layer/model/NotificationModel.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/widgets/NotificationCard.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/widgets/StatusDot.dart';

class NotificationListView extends StatelessWidget {
  final List<NotificationModel> notifications;

  const NotificationListView({
    super.key,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      separatorBuilder: (_, __) => const Divider(height: 32),
      itemBuilder: (context, index) {
        final item = notifications[index];
        final isUnread = item.readAt == null;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: NotificationCard(item: item)),
            const SizedBox(width: 8),
            StatusDot(isUnread: isUnread),
          ],
        );
      },
    );
  }
}