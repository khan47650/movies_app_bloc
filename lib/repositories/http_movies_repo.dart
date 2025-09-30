


import 'package:movies_bloc_flutter/models/movies_model.dart';
import 'package:movies_bloc_flutter/repositories/movies_repo.dart';

import '../data/networks/networkServices.dart';

class HttpMoviesRepository extends MoviesRepository{
  final _api=NetworkServices();
  @override
  Future<MoviesModel> submitData(MoviesModel moviesModel)async {
      final response=await _api.postApi(moviesModel);
      return MoviesModel.fromJson(response);

  }

  @override
  Future<List<MoviesModel>> getData()async {
    final response=await _api.getApi();
    return (response as List).map((e) => MoviesModel.fromJson(e)).toList();
  }

  @override
  Future<String> deleteItem(String id)async {
    final response=await _api.deleteApi(id);
    return response["message"]?? "Something went wrong";
  }

  @override
  Future<MoviesModel> editData(MoviesModel moviesModel)async {
   final response=await _api.putApi(moviesModel);
   return MoviesModel.fromJson(response);
  }

}