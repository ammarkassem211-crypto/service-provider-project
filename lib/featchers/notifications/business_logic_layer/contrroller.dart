import 'package:get/get.dart';
import 'package:service_provider/featchers/notifications/data_layer/model/NotificationModel.dart';
import 'package:service_provider/featchers/notifications/data_layer/sources/notificationService.dart';


class NotificationsController extends GetxController {
  final NotificationsService _service = NotificationsService();

  NotificationsController();

  var isLoading = true.obs;
  var notifications = <NotificationModel>[].obs;

  int get unreadCount =>
      notifications.where((n) => n.readAt == null).length;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      notifications.assignAll(await _service.getNotifications());
    } finally {
      isLoading.value = false;
    }
  }
}
