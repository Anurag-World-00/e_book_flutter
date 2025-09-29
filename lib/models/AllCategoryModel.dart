class AllCategoryModel {
  final String imageUrl;
  final String name;

  AllCategoryModel({required this.imageUrl, required this.name});

  Map<String, dynamic> toMap() {
    return {"imageUrl": imageUrl, "name": name};
  }

  factory AllCategoryModel.fromMap(Map<String, dynamic> map) {
    return AllCategoryModel(imageUrl: map['imageUrl'], name: map['name']);
  }
}
