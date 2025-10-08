import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/data/home_models/movies_model.dart.dart';
import 'package:netflix/logic/top_rated/state.dart';

class TopRatedCubit extends Cubit<TopRatedStates> {
  final Dio dio = Dio();
  TopRatedCubit() : super(TopRatedInitialState());

  /// function to get now playing movies
  Future getTopRatedMovies() async {
    emit(TopRatedLoadingState());
    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/top_rated?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      final topRatedMovies = MoviesModel.fromJson(response.data);
      emit(TopRatedSuccessState(resultsList: topRatedMovies.results));
    } catch (e) {
      emit(TopRatedErrorState(errorMessage: e.toString()));
    }
  }
}
