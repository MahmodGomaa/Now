class HorizontalCategoryModel {
  const HorizontalCategoryModel({required this.image, required this.name});
  final String image;
  final String name;
}

class VerticalCategoryModel {
  const VerticalCategoryModel({
    required this.address,
    required this.description,
    required this.image,
  });
  final String image;

  final String address;

  final String description;

  factory VerticalCategoryModel.fromJson(Map<String, dynamic> json) {
    return VerticalCategoryModel(
      image: json['image'] ?? "no image",
      address: json['title'] ?? 'no title',
      description: json['description'] ?? 'no description',
    );
  }
}
