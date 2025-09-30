

import 'package:equatable/equatable.dart';

abstract class AddMovieEvent extends Equatable{
 const AddMovieEvent();
  @override
  List<Object> get props => [];
}


class MovieTitleEvent extends AddMovieEvent{
  final String title;
 const MovieTitleEvent({required this.title});
  @override
  List<Object> get props => [title];
}

class MovieDescriptionEvent extends AddMovieEvent{
  final String description;
 const MovieDescriptionEvent ({required this.description});
  @override
  List<Object> get props => [description];
}

class MovieCategoryEvent extends AddMovieEvent{
  final String category;
  const MovieCategoryEvent ({required this.category});
  @override
  List<Object> get props => [category];
}
class MovieImageEvent extends AddMovieEvent{
  final String image;
  const MovieImageEvent ({required this.image});
  @override
  List<Object> get props => [image];
}
class SubmitBtnEvent extends AddMovieEvent{}
class EditBtnEvent extends AddMovieEvent{
  final String id;
  const EditBtnEvent({required this.id});
  @override
  List<Object> get props => [id];

}

