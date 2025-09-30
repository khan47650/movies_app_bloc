import 'package:movies_bloc_flutter/models/movies_model.dart';

abstract class BaseApiServices{
  Future<dynamic>postApi(MoviesModel moviesModel);
  Future<dynamic>putApi(MoviesModel moviesModel);
  Future<dynamic>getApi();
  Future<dynamic>deleteApi(String id);

}