

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movies_bloc_flutter/config/routes/routes_name.dart';
import 'package:movies_bloc_flutter/views/add_movie_view/add_movie_screen.dart';
import 'package:movies_bloc_flutter/views/home_view/home_screen.dart';

class AppRoutes{
  static Route<dynamic>generateRoutes(RouteSettings settings){
    switch(settings.name){
      case RoutesName.home:
        return MaterialPageRoute(builder: (context)=>HomeScreen());
      case RoutesName.addMovie:
        return MaterialPageRoute(builder: (context)=>AddMovieScreen());

      default:
        return MaterialPageRoute(builder: (context){
          return const Scaffold(
            body:Center(
              child: Text("No Route Found"),
            ),
          );

        }) ;
    }
  }
}