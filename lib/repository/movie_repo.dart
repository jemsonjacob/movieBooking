// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:movieapp/model/movie_model.dart';
import 'package:movieapp/service/api_service.dart';

class MovieRepository {
  final ApiServices apiServices;
  MovieRepository(this.apiServices);

  Future<List<MovieModel>> getMovies() async {
    return apiServices.fetchMovies();
  }
}
