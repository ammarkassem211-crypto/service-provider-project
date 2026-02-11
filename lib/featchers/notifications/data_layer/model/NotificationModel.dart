class NotificationModel {
  final String id;
  final String title;
  final String body;
  final List<dynamic> data;
  final String? type;
  final String? readAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.data,
    this.type,
    this.readAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      data: json['data'] ?? [],
      type: json['type'],
      readAt: json['read_at'],
    );
  }
}
