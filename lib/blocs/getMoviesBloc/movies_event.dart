

import 'package:equatable/equatable.dart';

abstract class MoviesEvent extends Equatable{
  const MoviesEvent();

  @override
  List<Object?> get props => [];
}


class GetMoviesEvent extends MoviesEvent{}
class DeleteMoviesEvent extends MoviesEvent{
  final String id;
  const DeleteMoviesEvent({required this.id});
  @override
  List<Object?> get props => [id];



}