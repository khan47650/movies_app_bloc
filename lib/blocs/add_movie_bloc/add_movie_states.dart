import 'package:equatable/equatable.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';

class AddMovieStates extends Equatable {
  final String image;
  final String title;
  final String description;
  final String category;
  final AppStatus statuses;
  final String message;

  const AddMovieStates({
    this.image = "",
    this.title="",
    this.description = "",
    this.category = "",
    this.statuses=AppStatus.INITIAL,
    this.message="",
  });

  AddMovieStates copyWith({String? title, String? description, String? category,String? image,AppStatus? statuses,String? message}) {
    return AddMovieStates(
      image: image ?? this.image,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      statuses: statuses??this.statuses,
      message: message?? this.message,
    );
  }

  @override
  List<Object?> get props => [image,title,description,category,statuses,message];
}
