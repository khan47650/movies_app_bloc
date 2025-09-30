import 'package:flutter/material.dart';
import 'package:movies_bloc_flutter/config/components/app_colors.dart';
import 'package:movies_bloc_flutter/views/add_movie_view/add_movie_screen.dart';
import 'package:movies_bloc_flutter/views/home_view/widgets/delete_dialog.dart';

import '../../../models/movies_model.dart';

class MoviesListView extends StatelessWidget {
  final List<MoviesModel> movies;

  const MoviesListView({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
              showDragHandle: true,
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (context) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: movie.image.isNotEmpty
                            ? Image.network(
                          movie.image,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 180,
                            color: Colors.grey[300],
                            child:
                            const Icon(Icons.movie, size: 50),
                          ),
                        )
                            : Container(
                          height: 180,
                          width: double.infinity,
                          color: Colors.grey[300],
                          child: const Icon(Icons.movie, size: 50),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      movie.description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text(
                          "Category: ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          movie.category,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          child: Card(
            child: ListTile(
              leading: Image.network(
                movie.image,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.movie),
              ),
              title: Text(movie.title),
              subtitle: Text(movie.description),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddMovieScreen(
                            moviesModel: movie,
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.edit, color: AppColors.greenColor),
                  ),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) {
                          return DeleteDialog(
                            titleText: "Delete Item",
                            text:
                            "Are you sure! You want to delete this item?",
                            id: movie.id,
                            parentContext: context,
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.delete, color: AppColors.redColor),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
