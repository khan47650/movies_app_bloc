import 'package:flutter/material.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_bloc.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_event.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utils/app_enums.dart';


class CustomTextfield extends StatelessWidget {
  final String hintText;
  final FocusNode currentFocus;
  final FocusNode? nextFocus;
  final TextInputType keyboardType;
  final bool obscureText;
  final int maxLines;
  final FormFieldValidator<String>? validator;
  final FieldType fieldType;
  final TextEditingController? controller;

  const CustomTextfield({
    super.key,
    required this.hintText,
    required this.currentFocus,
    required this.fieldType,
    this.controller,
    this.nextFocus,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddMoviesBloc, AddMovieStates>(
      buildWhen: (previous, current) {
        switch (fieldType) {
          case FieldType.title:
            return previous.title != current.title;
          case FieldType.description:
            return previous.description != current.description;
          case FieldType.category:
            return previous.category != current.category;
        }
      },
      builder: (context, state) {
        return TextFormField(
          controller: controller,
          focusNode: currentFocus,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
          onChanged: (value) {
            switch (fieldType) {
              case FieldType.title:
                context.read<AddMoviesBloc>().add(MovieTitleEvent(title: value));
                break;
              case FieldType.description:
                context
                    .read<AddMoviesBloc>()
                    .add(MovieDescriptionEvent(description: value));
                break;
              case FieldType.category:
                context
                    .read<AddMoviesBloc>()
                    .add(MovieCategoryEvent(category: value));
                break;
            }
          },
          textInputAction:
          nextFocus != null ? TextInputAction.next : TextInputAction.done,
          onFieldSubmitted: (_) {
            if (nextFocus != null) {
              FocusScope.of(context).requestFocus(nextFocus);
            } else {
              currentFocus.unfocus();
            }
          },
        );
      },
    );
  }
}

