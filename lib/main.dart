import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:movieapp/model/wishlist_model.dart';
import 'package:movieapp/repository/movie_repo.dart';
import 'package:movieapp/service/api_service.dart';
import 'package:movieapp/view_model/bloc/movie_bloc.dart';
import 'package:movieapp/views/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(WishlistModelAdapter());

  await Hive.openBox<WishlistModel>('wishlist');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MovieBloc>(
      create: (_) =>
          MovieBloc(MovieRepository(ApiServices()))..add(FetchMovieEvent()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Movie Explorer',

        home: const MainScreen(),
      ),
    );
  }
}
