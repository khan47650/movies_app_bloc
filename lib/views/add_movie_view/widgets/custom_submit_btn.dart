import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_event.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_states.dart';
import 'package:movies_bloc_flutter/config/routes/routes_name.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';
import '../../../blocs/add_movie_bloc/add_movie_bloc.dart';
import '../../../config/components/app_flush_bar.dart';

class CustomSubmitBtn extends StatelessWidget {
  final formKey;
  final bool isEdit;
  final String movieId;

  const CustomSubmitBtn({
    super.key,
    required this.formKey,
    this.isEdit = false,
    this.movieId=""
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddMoviesBloc, AddMovieStates>(
      listenWhen: (previous, current) =>
      previous.statuses != current.statuses,
      listener: (context, state) {
        if (state.statuses == AppStatus.FAILURE) {
          AppFlushBar.flushbarMessages(state.message.toString(), context);
        }
        if (state.statuses == AppStatus.SUCCESS) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesName.home,
                (route) => false,
          );
        }
      },
      child: BlocBuilder<AddMoviesBloc, AddMovieStates>(
        buildWhen: (previous, current) =>
        previous.statuses != current.statuses,
        builder: (context, state) {
          return ElevatedButton(
            onPressed: () {
              final formState = formKey.currentState;
              if (formState != null && formState.validate()) {
                if (isEdit) {
                  print(movieId);
                  context.read<AddMoviesBloc>().add(EditBtnEvent(id:movieId));
                } else {
                  context.read<AddMoviesBloc>().add(SubmitBtnEvent());
                }
              }
            },
            child: state.statuses == AppStatus.LOADING
                ? const CircularProgressIndicator()
                : Text(isEdit ? "Update Movie" : "Submit Movie"),
          );
        },
      ),
    );
  }
}

