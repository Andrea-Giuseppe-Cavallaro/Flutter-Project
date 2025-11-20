class Model {
  final int id;
  final String name;
  final String image;
  final String description;
  bool isFavorite;

  Model({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    this.isFavorite = false,
  });

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      description: json['description'],
      isFavorite: false,
    );
  }
}
