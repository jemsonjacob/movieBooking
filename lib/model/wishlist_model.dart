import 'package:hive/hive.dart';
import 'package:movieapp/model/movie_model.dart';

part 'wishlist_model.g.dart';

@HiveType(typeId: 1)
class WishlistModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String image;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  final List<String> category;

  @HiveField(5)
  final int duration;

  @HiveField(6)
  final String? releaseDate;

  @HiveField(7)
  final String? language;

  @HiveField(8)
  final String overview;

  WishlistModel({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.category,
    required this.duration,
    this.releaseDate,
    this.language,
    required this.overview,
  });

  MovieModel toMovieModel() {
    return MovieModel(
      id: id,
      title: title,
      images: image.isNotEmpty ? [image] : [],
      category: category,
      rating: rating,
      duration: duration,
      pgRate: null,
      releaseDate: releaseDate,
      language: language,
      cast: [],
      overview: overview,
    );
  }
}
