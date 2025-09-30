
import 'package:movies_bloc_flutter/models/movies_model.dart';

abstract class MoviesRepository{
  Future<MoviesModel>submitData(MoviesModel moviesModel);
  Future<List<MoviesModel>>getData();
  Future<String>deleteItem(String id);
  Future<MoviesModel>editData(MoviesModel moviesModel);


}