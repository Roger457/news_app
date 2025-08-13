class Article {
  final String? source;
  final String? author;
  final String title;
  final String description;
  final DateTime publishedAt;
  final String? urlToImage;
  final String url;

  Article({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.urlToImage,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      source: json['source']['name'],
      author: json['author'],
      title: json['title'],
      description: json['description'] ?? '',
      publishedAt: DateTime.parse(json['publishedAt']),
      urlToImage: json['urlToImage'],
      url: json['url'],
    );
  }

  String get formattedDate {
    return '${publishedAt.month}/${publishedAt.day}/${publishedAt.year}';
  }
}