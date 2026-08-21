class MovieModel {
  final int id;
  final String title;
  final List<String> images;
  final List<String> category;
  final double rating;
  final int duration;
  final String? pgRate;
  final String? releaseDate;
  final String? language;
  final List<String> cast;
  final String overview;

  MovieModel({
    required this.id,
    required this.title,
    required this.images,
    required this.category,
    required this.rating,
    required this.duration,
    this.pgRate,
    this.releaseDate,
    this.language,
    required this.cast,
    required this.overview,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'] ?? 0,
      title: json['name'] ?? '',
      images: [if (json['image']?['medium'] != null) json['image']['medium']],
      category: List<String>.from(json['genres'] ?? []),
      rating: (json['rating']?['average'] ?? 0).toDouble(),
      duration: json['runtime'] ?? 0,
      pgRate: null,
      releaseDate: json['premiered'],
      language: json['language'],
      cast: [],
      overview: _removeHtmlTags(json['summary'] ?? ''),
    );
  }

  static String _removeHtmlTags(String text) {
    return text.replaceAll(RegExp(r'<[^>]*>'), '');
  }
}
