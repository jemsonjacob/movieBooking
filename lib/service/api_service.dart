import 'package:dio/dio.dart';
import 'package:movieapp/model/movie_model.dart';

class ApiServices {
  final Dio dio = Dio();
  static const String _baseUrl = 'https://api.tvmaze.com';

  Future<List<MovieModel>> fetchMovies() async {
    final response = await dio.get("$_baseUrl/shows");
    // print(response);

    if (response.statusCode == 200) {
      return (response.data as List)
          .map((e) => MovieModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }
}
