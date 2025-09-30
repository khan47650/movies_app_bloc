import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_bloc.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_event.dart';
import 'package:movies_bloc_flutter/blocs/add_movie_bloc/add_movie_states.dart';
import 'package:movies_bloc_flutter/config/components/custom_textField.dart';
import 'package:movies_bloc_flutter/config/components/reuseable_appBar.dart';
import 'package:movies_bloc_flutter/main.dart';
import 'package:movies_bloc_flutter/models/movies_model.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';
import 'package:movies_bloc_flutter/views/add_movie_view/widgets/custom_submit_btn.dart';

class AddMovieScreen extends StatefulWidget {
  final MoviesModel? moviesModel;
  AddMovieScreen({super.key, this.moviesModel});

  @override
  State<AddMovieScreen> createState() => _AddMovieScreenState();
}

class _AddMovieScreenState extends State<AddMovieScreen> {
  late AddMoviesBloc moviesBloc;
  FocusNode titleFocus = FocusNode();
  FocusNode descriptionFocus = FocusNode();
  FocusNode categoryFocus = FocusNode();
  final _formkey = GlobalKey<FormState>();
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController categoryController;
  String movieId="";

  @override
  void initState() {
    super.initState();
    moviesBloc = AddMoviesBloc(repository: getIt());
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    categoryController = TextEditingController();
    if (widget.moviesModel != null) {
      var movie = widget.moviesModel!;
      print(movie);
      moviesBloc.add(MovieTitleEvent(title: movie.title));
      moviesBloc.add(MovieDescriptionEvent(description: movie.description));
      moviesBloc.add(MovieCategoryEvent(category: movie.category));
      if (movie.image.isNotEmpty) {
        moviesBloc.add(MovieImageEvent(image: movie.image));
      }
      titleController.text = movie.title;
      descriptionController.text = movie.description;
      categoryController.text = movie.category;
      movieId=movie.id;
    }
    else{
      print("Movie model is null");
    }
  }

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      context
          .read<AddMoviesBloc>()
          .add(MovieImageEvent(image: pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.moviesModel != null;

    return Scaffold(
      appBar: ReuseableAppbar(
        title: isEdit ? "Edit Movie" : "Add Movie",
        showBackArrow: true,
        showRightIcon: false,
      ),
      body: BlocProvider(
        create: (_) => moviesBloc,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  BlocBuilder<AddMoviesBloc, AddMovieStates>(
                    builder: (context, state) {
                      if (state.image.isNotEmpty) {
                        final isNetworkImage = state.image.startsWith("http");
                        return Column(
                          children: [
                            isNetworkImage
                                ? Image.network(
                              state.image,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                                : Image.file(
                              File(state.image),
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            TextButton(
                              onPressed: () => _pickImage(context),
                              child: const Text("Change Image"),
                            ),
                          ],
                        );
                      }
                      return InkWell(
                        onTap: () => _pickImage(context),
                        child: Container(
                          height: 180,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.add_a_photo,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  CustomTextfield(
                    controller: titleController,
                    hintText: "Enter title",
                    currentFocus: titleFocus,
                    nextFocus: descriptionFocus,
                    fieldType: FieldType.title,
                    validator: (val) =>
                    val == null || val.isEmpty ? "Title is required" : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfield(
                    controller: descriptionController,
                    hintText: "Enter description",
                    currentFocus: descriptionFocus,
                    nextFocus: categoryFocus,
                    fieldType: FieldType.description,
                    validator: (val) => val == null || val.isEmpty
                        ? "Description is required"
                        : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfield(
                    controller: categoryController,
                    hintText: "Enter category",
                    currentFocus: categoryFocus,
                    fieldType: FieldType.category,
                    validator: (val) => val == null || val.isEmpty
                        ? "Category is required"
                        : null,
                  ),
                  const SizedBox(height: 20),
                  CustomSubmitBtn(
                    formKey: _formkey,
                    isEdit: isEdit,
                    movieId: movieId,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

