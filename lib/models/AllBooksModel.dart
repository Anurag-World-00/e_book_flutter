class AllBooksModel {
  final String author;
  final String category;
  final String imageUrl;
  final String name;
  final String url;

  AllBooksModel({
    required this.author,
    required this.category,
    required this.imageUrl,
    required this.name,
    required this.url,
  });

  Map<String, dynamic> toMap() {
    return {
      "author": author,
      "category": category,
      "imageUrl": imageUrl,
      "name": name,
      "url": url,
    };
  }

  factory AllBooksModel.fromMap(Map<String, dynamic> map) {
    return AllBooksModel(
      author: map['author'],
      category: map['category'],
      imageUrl: map['imageUrl'],
      name: map['name'],
      url: map['url'],
    );
  }
}
