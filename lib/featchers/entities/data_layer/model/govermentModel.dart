
class SocialLinks {
  final int? id;
  final String? type_case_name;
  final String? value;

  SocialLinks({this.id, this.type_case_name, this.value});

  factory SocialLinks.fromJson(Map<String, dynamic> json) {
    return SocialLinks(
      id: json['id'],
      type_case_name: json['type_case_name'],
      value: json['value'],
    );
  }
}

class Govermentmodel {
  final int? id;
  final String? name;
  final String? svg_image;
  final List<SocialLinks>? socialLinks; 
   

  Govermentmodel({
    this.id,
    this.name,
    this.svg_image,
    this.socialLinks,
  });

  factory Govermentmodel.fromJson(Map<String, dynamic> json) {
    return Govermentmodel(
      id: json['id'],
      name: json['name'],
      svg_image: json['svg_image'],
      socialLinks: (json['socialLinks'] != null && json['socialLinks'] is List)
          ? (json['socialLinks'] as List).map((i) => SocialLinks.fromJson(i)).toList()
          : [],
        
    );
  }

  static List<Govermentmodel> listFromJson(List<dynamic> json) {
    return json.map((element) => Govermentmodel.fromJson(element)).toList();
  }
}
