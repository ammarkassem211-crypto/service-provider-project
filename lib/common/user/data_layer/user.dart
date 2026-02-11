class City {
  final int? id;
  final String? name;
  final State? state;

  City({
    this.id,
    this.name,
    this.state,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      state: State.fromJson(json['state']) ?? State(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'state': state?.toJson(),
    };
  }
}

class State {
  int? id;
  String? name;

  State({
    this.id,
    this.name,
  });

  factory State.fromJson(Map<String, dynamic> json) {
    return State(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class User {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final int? cityId;
  final String? image;
  final City? city;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.phone,
    this.cityId,
    this.image,
    this.city,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phone: json['phone'],
      cityId: json['city_id'],
      image: json['image'],
      city: City.fromJson(json['city']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'city_id': cityId,
      'image': image,
      'city': city?.toJson(),
    };
  }
}
