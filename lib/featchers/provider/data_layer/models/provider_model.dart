

class MediaImage {
  final int? id;
  final String? name;
  final String? originalUrl;

  MediaImage({this.id, this.name, this.originalUrl});

  factory MediaImage.fromJson(Map<String, dynamic> json) {
    return MediaImage(
      id: json['id'],
      name: json['name'],
      originalUrl: json['original_url'],
    );
  }
}

class Gallery {
  final int? id;
  final String? collectionName;
  final String? originalUrl;

  Gallery({this.id, this.collectionName, this.originalUrl});

  factory Gallery.fromJson(Map<String, dynamic> json) {
    return Gallery(
      id: json['id'],
      collectionName: json['collection_name'],
      originalUrl: json['original_url'],
    );
  }
}

class Tag {
  final int? id;
  final String? name;

  Tag({this.id, this.name});

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(
      id: json['id'],
      name: json['name'],
    );
  }
}

class SubCategory {
  final int id;
  final String? name;
  final String? description;
  final String? svgImage;
  final Category? category ;

  SubCategory({required this.id, this.name, this.description, this.svgImage , this.category});

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      svgImage: json['svg_image'],
      category: json['category'] != null ? Category.fromJson(json['category']) : null ,
    );
  }
}
class Category {
  final int? id;
  final String? name;
  final String? svgImage;

  Category({this.id, this.name, this.svgImage});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      svgImage: json['svg_image'],
    );
  }
}
class SocialLinks {
  final int? id;
  final String? typeCaseName;
  final String? value;

  SocialLinks({this.id, this.typeCaseName, this.value});

  factory SocialLinks.fromJson(Map<String, dynamic> json) {
    return SocialLinks(
      id: json['id'],
      typeCaseName: json['type_case_name'],
      value: json['value'],
    );
  }
}

class ProviderModel {
  final int id;
  final String? providerName;
  final String? shopName;
  final String? description;
  final String? address;
  final int? views;
  final int? status;
  final int? statusLabel;
  final int? statusCaseName;
  final MediaImage? mainImage;
  final SubCategory? subCategory;
  final List<Tag>? tags;
  final List<Gallery>? gallery;
   final List<SocialLinks>? socialLinks;

  ProviderModel({
    required this.id,
    this.providerName,
    this.shopName,
    this.description,
    this.address,
    this.views,
    this.status,
    this.statusLabel,
    this.statusCaseName,
    this.subCategory,
    this.mainImage,
    this.tags,
    this.gallery,
    this.socialLinks,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) {
    
  //   final media = json['media'] as Map<String, dynamic>?;

  //   return ProviderModel(
  //     id: json['id'] ?? 0,
  //     providerName: json['provider_name'],
  //     shopName: json['shop_name'],
  //     description: json['description'],
  //     address: json['address'],
  //     views: json['views'],
  //     status: json['status'],
  //     statusLabel: json['status_label'],
  //     statusCaseName: json['status_case_name'],

      
  //     mainImage: (media != null && media['image'] is List && (media['image'] as List).isNotEmpty)
  //         ? MediaImage.fromJson(media['image'][0])
         
  //         : null,

     
  //     gallery: (media != null && media['gallery'] is List)
  //         ? (media['gallery'] as List).map((i) => Gallery.fromJson(i)).toList()
  //         : [],

     
  //     tags: (json['tags'] != null && json['tags'] is List)
  //         ? (json['tags'] as List).map((i) => Tag.fromJson(i)).toList()
  //         : [],

  //     subCategory: json['subCategory'] != null
  //         ? SubCategory.fromJson(json['subCategory'])
  //         : null,

  //   List<SocialLinks> socialLinks = [];
  //   if (json['socialLinks'] is List) {
  //     socialLinks = (json['socialLinks'] as List)
  //         .where((item) => item is Map<String, dynamic>)
  //         .map((item) => SocialLinks.fromJson(item as Map<String, dynamic>))
  //         .toList();
  //   );
  // }
  // }
 
    final Map<String, dynamic>? media = (json['media'] is Map<String, dynamic>)
        ? json['media'] as Map<String, dynamic>
        : null;

    
    MediaImage? mainImage;
    if (media != null && media['image'] is List && (media['image'] as List).isNotEmpty) {
      final firstImage = (media['image'] as List)[0];
      if (firstImage is Map<String, dynamic>) {

        mainImage = MediaImage.fromJson(firstImage);
      }
    }

    List<Gallery> gallery = [];
    if (media != null && media['gallery'] is List) {
      gallery = (media['gallery'] as List)
          .where((item) => item is Map<String, dynamic>)
          .map((item) => Gallery.fromJson(item as Map<String, dynamic>))
          .toList();
    }

   
    List<Tag> tags = [];
    if (json['tags'] is List) {
      tags = (json['tags'] as List)
          .where((item) => item is Map<String, dynamic>)
          .map((item) => Tag.fromJson(item as Map<String, dynamic>))
          .toList();
    }

   
    SubCategory? subCategory;
    if (json['subCategory'] is Map<String, dynamic>) {
      subCategory = SubCategory.fromJson(json['subCategory'] as Map<String, dynamic>);
    }

   

    List<SocialLinks> socialLinks = [];
    if (json['socialLinks'] is List) {
      socialLinks = (json['socialLinks'] as List)
          .where((item) => item is Map<String, dynamic>)
          .map((item) => SocialLinks.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    return ProviderModel(
      id: json['id'] ?? 0,
      providerName: json['provider_name'],
      shopName: json['shop_name'],
      description: json['description'],
      address: json['address'],
      views: json['views'],
      status: json['status'],
      statusLabel: json['status_label'],
      statusCaseName: json['status_case_name'],
      mainImage: mainImage,
      subCategory: subCategory,
      tags: tags,
      gallery: gallery,
      socialLinks: socialLinks,
    );
  }


  static List<ProviderModel> listFromJson(List<dynamic> json) {
    return json.map((element) => ProviderModel.fromJson(element)).toList();
  }
}
