class OfferModel {
  final int id;
  final String title;
  final String start;
  final String end;
  final int status;
  final String statusLabel;
  final String statusCaseName;

  // Media
  final int imageId;
  final String imageUrl;

  // Service Provider
  final int serviceProviderId;
  final String providerName;
  final String shopName;
  final String description;
  final String address;
  final int views;
  final int providerStatus;

  OfferModel({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    required this.status,
    required this.statusLabel,
    required this.statusCaseName,
    required this.imageId,
    required this.imageUrl,
    required this.serviceProviderId,
    required this.providerName,
    required this.shopName,
    required this.description,
    required this.address,
    required this.views,
    required this.providerStatus,
  });

factory OfferModel.fromJson(Map<String, dynamic> json) {
  final media = json['media'] as Map<String, dynamic>?;

  final images = (media != null && media['image'] != null)
      ? List<Map<String, dynamic>>.from(media['image'])
      : [];

  final image = images.isNotEmpty ? images.first : null;

  final provider = json['serviceProvider'] as Map<String, dynamic>?;

  return OfferModel(
    id: json['id'],
    title: json['title'] ?? '',
    start: json['start'] ?? '',
    end: json['end'] ?? '',
    status: json['status'] ?? 0,
    statusLabel: json['status_label'] ?? '',
    statusCaseName: json['status_case_name'] ?? '',
    imageId: image?['id'] ?? 0,
    imageUrl: image?['original_url'] ?? '', 
    serviceProviderId: json['service_provider_id'] ?? 0,
    providerName: provider?['provider_name'] ?? '',
    shopName: provider?['shop_name'] ?? '',
    description: provider?['description'] ?? '',
    address: provider?['address'] ?? '',
    views: provider?['views'] ?? 0,
    providerStatus: provider?['status'] ?? 0,
  );
}

  static List<OfferModel> listFromJson(List<dynamic> json) {
  List<OfferModel> offers = [];
  json.forEach((Element) {offers.add(OfferModel.fromJson(Element));});
  return offers;
}
}
