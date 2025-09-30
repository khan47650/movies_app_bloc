import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_bloc_flutter/blocs/getMoviesBloc/movies_event.dart';
import 'package:movies_bloc_flutter/config/components/reuseable_appBar.dart';
import 'package:movies_bloc_flutter/config/routes/routes_name.dart';
import 'package:movies_bloc_flutter/main.dart';
import 'package:movies_bloc_flutter/utils/app_enums.dart';
import 'package:movies_bloc_flutter/views/home_view/widgets/movies_listView.dart';

import '../../blocs/getMoviesBloc/movies_bloc.dart';
import '../../blocs/getMoviesBloc/movies_states.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late MoviesBloc moviesBloc;

  @override
  void initState() {
    super.initState();
    moviesBloc = MoviesBloc(repository: getIt());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReuseableAppbar(
        title: "Home",
        showBackArrow: false,
        showRightIcon: true,
        onRightIcon: () {
          Navigator.pushNamed(context, RoutesName.addMovie);
        },
      ),
      body: BlocProvider(
        create: (context) => moviesBloc..add(GetMoviesEvent()),
        child: BlocListener<MoviesBloc, MoviesStates>(
          listenWhen: (previous,current)=>previous.deleteResponse.statuses!=current.deleteResponse.statuses,
          listener: (context, state) {

           if(state.deleteResponse.statuses==AppStatus.SUCCESS){
             context.read<MoviesBloc>().add(GetMoviesEvent());
           }else if(state.deleteResponse.statuses==AppStatus.FAILURE){
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text("Failed to delete movie")),
             );
           }
  },
  child: BlocBuilder<MoviesBloc, MoviesStates>(
          buildWhen: (previous,current)=>previous.moviesList!=current.moviesList,
          builder: (context, state) {
            switch (state.moviesList.statuses) {
              case AppStatus.LOADING:
                return const Center(child: CircularProgressIndicator());
              case AppStatus.SUCCESS:
                final movies = state.moviesList.data ?? [];
                if (movies.isEmpty) {
                  return const Center(child: Text("No movies found"));
                }
                return MoviesListView(movies: movies);

              case AppStatus.FAILURE:
                print(state.moviesList.message.toString());
                return Center(
                  child: Text("Error: ${state.moviesList.message}"),
                );
              default:
                return const SizedBox.shrink();
            }
          },
        ),
),
      ),
    );
  }
}
