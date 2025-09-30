import 'package:bloc/bloc.dart';
import 'package:movies_bloc_flutter/blocs/getMoviesBloc/movies_event.dart';
import 'package:movies_bloc_flutter/blocs/getMoviesBloc/movies_states.dart';
import 'package:movies_bloc_flutter/data/responses/app_responses.dart';
import 'package:movies_bloc_flutter/repositories/movies_repo.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesStates> {
  MoviesRepository repository;

  MoviesBloc({required this.repository})
    : super(MoviesStates(moviesList: ApiResponse.loading())) {
    on<GetMoviesEvent>(_getData);
    on<DeleteMoviesEvent>(_deleteMovie);
  }

  void _getData(GetMoviesEvent event, Emitter<MoviesStates> emit) async {
    await repository
        .getData()
        .then((response) {
          emit(state.copyWith(moviesList: ApiResponse.completed(response)));
        })
        .onError((error, stackTrace) {
          emit(state.copyWith(moviesList: ApiResponse.error(error.toString())));
        });
  }

  void _deleteMovie(DeleteMoviesEvent event,Emitter<MoviesStates>emit)async{
   await repository.deleteItem(event.id).then((value){
     emit(state.copyWith(deleteResponse: ApiResponse.completed(value)));
     emit(state.copyWith(deleteResponse: ApiResponse.initial()));
    }).onError((error,stackTrace){
      emit(state.copyWith(deleteResponse:ApiResponse.error(error.toString())));

    });
  }
}
