import 'package:hive/hive.dart';
import 'package:movieapp/model/movie_model.dart';
import 'package:movieapp/model/wishlist_model.dart';

class WishlistService {
  final Box<WishlistModel> box;

  WishlistService(this.box);

  bool isInWishlist(int movieId) {
    return box.values.any((movie) => movie.id == movieId);
  }

  Future<void> addToWishlist(MovieModel movie) async {
    if (isInWishlist(movie.id)) {
      return;
    }

    final wishlistMovie = WishlistModel(
      id: movie.id,
      title: movie.title,
      image: movie.images.isNotEmpty ? movie.images.first : '',
      rating: movie.rating,
      category: movie.category,
      duration: movie.duration,
      releaseDate: movie.releaseDate,
      language: movie.language,
      overview: movie.overview,
    );

    await box.add(wishlistMovie);
  }

  Future<void> removeFromWishlist(int movieId) async {
    final key = box.keys.firstWhere((key) => box.get(key)?.id == movieId);

    await box.delete(key);
  }

  List<WishlistModel> getWishlist() {
    return box.values.toList();
  }
}
