class Subcategoriesmodel {
  final int? id ;
  final String? name ;
  final String? description ;
  final String? svg_image ;
  
  Subcategoriesmodel({this.id , this.name , this.description , this.svg_image}) ;

  factory Subcategoriesmodel.fromJson(Map<String, dynamic> json) {
    return Subcategoriesmodel(
      id : json['id'],
      name: json['name'],
      description : json['description'],
      svg_image : json['svg_image']
    );
  }
}