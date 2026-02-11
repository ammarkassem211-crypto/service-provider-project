class Tagsmodel {
  final int? id;
  final String? name;
  Tagsmodel({
    this.id ,
    this.name
  });
  factory Tagsmodel.fromJson(Map<String, dynamic> json) {
    return Tagsmodel(
       id: json['id'] is int ? json['id'] : null,
      name: json['name']?.toString(),
    );
  }
}