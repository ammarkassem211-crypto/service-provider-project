class Slidermodel {
  final int id ;
  final String title ;
  final String imageUrl ;
  Slidermodel({
    required this.id ,
    required this.title,
    required this.imageUrl
  });
  factory Slidermodel.fromJson(Map<String, dynamic> json) {
    return Slidermodel(
      id: json['id'], 
      title: json['title'],
       imageUrl: json['image']
       );
  }
  static List<Slidermodel> listFromJson(List<dynamic> json) {
  List<Slidermodel> sliders = [];
  json.forEach((Element) {sliders.add(Slidermodel.fromJson(Element));});
  return sliders;
}
}