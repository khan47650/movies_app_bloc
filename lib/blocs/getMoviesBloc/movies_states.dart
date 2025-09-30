import 'package:equatable/equatable.dart';
import 'package:movies_bloc_flutter/data/responses/app_responses.dart';
import 'package:movies_bloc_flutter/models/movies_model.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';

class MoviesStates extends Equatable {
  final ApiResponse<List<MoviesModel>> moviesList;
  final ApiResponse<String> deleteResponse;

  const MoviesStates({required this.moviesList,this.deleteResponse= const ApiResponse<String>.initial()});

  MoviesStates copyWith({ApiResponse<List<MoviesModel>>? moviesList,ApiResponse<String>? deleteResponse}) {
    return MoviesStates(moviesList: moviesList ?? this.moviesList,deleteResponse: deleteResponse??this.deleteResponse);
  }

  @override
  List<Object?> get props => [moviesList,deleteResponse];
}
