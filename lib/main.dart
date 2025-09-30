import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:movies_bloc_flutter/config/routes/app_routes.dart';
import 'package:movies_bloc_flutter/config/routes/routes_name.dart';
import 'package:movies_bloc_flutter/repositories/http_movies_repo.dart';
import 'package:movies_bloc_flutter/repositories/movies_repo.dart';


GetIt getIt=GetIt.instance;
void main() {
  serviceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: RoutesName.home,
      onGenerateRoute: AppRoutes.generateRoutes,

    );
  }

}
void serviceLocator() {
  getIt.registerLazySingleton<MoviesRepository>(()=>HttpMoviesRepository());
}

