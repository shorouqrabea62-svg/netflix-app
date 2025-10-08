import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/logic/now_playing/cubit.state.dart';
import 'package:netflix/logic/popular/cubit.dart';
import 'package:netflix/logic/top_rated/cubit.dart';
import 'package:netflix/presentation/widgets/now_playing_widget.dart';
import 'package:netflix/presentation/widgets/popular_widget.dart';
import 'package:netflix/presentation/widgets/top_rated_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) =>
              NowPlayingCubit()..getNowPlayingMovies(),
        ),
        BlocProvider(
          create: (BuildContext context) => PopularCubit()..getPopularMovies(),
        ),
        BlocProvider(
          create: (BuildContext context) =>
              TopRatedCubit()..getTopRatedMovies(),
        ),
      ],
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SingleChildScrollView(
            child: Column(
              spacing: 20,
              children: [NowPlayingWidget(), PopularWidget(), TopRatedWidget()],
            ),
          ),
        ),
      ),
    );
  }
}
