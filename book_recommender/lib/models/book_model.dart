class Book {
  String title;
  int numRatings;
  double avgRating;
  String author;
  int yearOfPublication;
  String imageUrl;

  Book({
    required this.title,
    required this.numRatings,
    required this.avgRating,
    required this.author,
    required this.yearOfPublication,
    required this.imageUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'],
      numRatings: json['total_ratings'] ?? 0,
      avgRating: json['rating']?? 0,
      author: json['author'],
      yearOfPublication: json['Year-Of-Publication'] ?? 0,
      imageUrl: json['image'],
    );
  }
  static List<Book> parseBooksFromJson(List<dynamic> jsonList) {
    return jsonList.map((json) => Book.fromJson(json)).toList();
  }

}
