import 'package:bloc/bloc.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_event.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_states.dart';
import 'package:movies_bloc_flutter/models/movies_model.dart';
import 'package:movies_bloc_flutter/repositories/movies_repo.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';

class AddMoviesBloc extends Bloc<AddMovieEvent, AddMovieStates> {

  MoviesRepository repository;

  AddMoviesBloc({required this.repository}) :super(const AddMovieStates()) {
    on<MovieTitleEvent>(_addTitle);
    on<MovieDescriptionEvent>(_addDescription);
    on<MovieCategoryEvent>(_addCategory);
    on<MovieImageEvent>(_addImage);
    on<SubmitBtnEvent>(_submitMovie);
    on<EditBtnEvent>(_editMovie);
  }

  void _addTitle(MovieTitleEvent event, Emitter<AddMovieStates>emit) {
    emit(state.copyWith(title: event.title));
  }

  void _addDescription(MovieDescriptionEvent event, Emitter<AddMovieStates>emit) {
    emit(state.copyWith(description: event.description));
  }

  void _addCategory(MovieCategoryEvent event, Emitter<AddMovieStates>emit) {
    emit(state.copyWith(category: event.category));
  }

  void _addImage(MovieImageEvent event, Emitter<AddMovieStates>emit) {
    emit(state.copyWith(image: event.image));
  }

  Future<void> _submitMovie(SubmitBtnEvent event, Emitter<AddMovieStates> emit) async {
    emit(state.copyWith(
      statuses: AppStatus.LOADING,
      message: "Submitting movie...",
    ));
    print("image :"+state.image);
    print("title :"+state.title);
    print("description :"+state.description);
    print("icategory :"+state.category);
    final moviesModel = MoviesModel(
      image: state.image,
      title: state.title,
      description: state.description,
      category: state.category,
    );
    await repository.submitData(moviesModel).then((value) async {
      if (value.title.isEmpty) {
        emit(state.copyWith(
          statuses: AppStatus.FAILURE,
          message: "Failed to add movie",
        ));
        print("Failed to add movie");
      } else {
        emit(state.copyWith(statuses: AppStatus.SUCCESS, message: "Movie added successfully",
        ));
        print("Movie Added: ${value.title}");
      }
    }).onError((error, stackTrace) {
      emit(state.copyWith(
        statuses: AppStatus.FAILURE,
        message: error.toString(),
      ));
      print("Error: $error");
    });
  }

  Future<void> _editMovie(EditBtnEvent event,Emitter<AddMovieStates>emit)async{
    emit(state.copyWith(
      statuses: AppStatus.LOADING,
      message: "Submitting movie...",
    ));
    print("image :"+state.image);
    print("title :"+state.title);
    print("description :"+state.description);
    print("icategory :"+state.category);
    final moviesModel = MoviesModel(
      id: event.id,
      image: state.image,
      title: state.title,
      description: state.description,
      category: state.category,
    );
    await repository.editData(moviesModel).then((value) async {
      if (value.title.isEmpty) {
        emit(state.copyWith(
          statuses: AppStatus.FAILURE,
          message: "Failed to update movie",
        ));
        print("Failed to update movie");
      } else {
        emit(state.copyWith(statuses: AppStatus.SUCCESS, message: "Movie updated successfully",
        ));
        print("Movie updated: ${value.title}");
      }
    }).onError((error, stackTrace) {
      emit(state.copyWith(
        statuses: AppStatus.FAILURE,
        message: error.toString(),
      ));
      print("Error: $error");
    });
  }


}