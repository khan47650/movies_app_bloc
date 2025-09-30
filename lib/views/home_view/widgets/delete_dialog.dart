import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_bloc_flutter/blocs/getMoviesBloc/movies_bloc.dart';
import 'package:movies_bloc_flutter/blocs/getMoviesBloc/movies_event.dart';


class DeleteDialog extends StatelessWidget {
  final String titleText;
  final String text;
  final String id;
  final BuildContext parentContext;
  const DeleteDialog({super.key,required this.titleText,required this.text,required this.id,required this.parentContext});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title:Text(titleText) ,
      content: Text(text),
      actions: [
        TextButton(onPressed:(){
          parentContext.read<MoviesBloc>().add(DeleteMoviesEvent(id: id));
          Navigator.of(context).pop();

        },child: Text("Delete"),),
        TextButton(onPressed:()=>Navigator.of(context).pop(), child: Text("Cancel")),
      ],
    );
  }
}
