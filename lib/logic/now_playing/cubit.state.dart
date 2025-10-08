import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/data/home_models/movies_model.dart.dart';
import 'package:netflix/logic/now_playing/state.dart';

class NowPlayingCubit extends Cubit<NowPlayingStates> {
  final Dio dio = Dio();
  NowPlayingCubit() : super(NowPlayingInitialState());

  /// function to get now playing movies
  Future getNowPlayingMovies() async {
    emit(NowPlayingLoadingState());
    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      final nowPlayingMovies = MoviesModel.fromJson(response.data);
      emit(NowPlayingSuccessState(resultsList: nowPlayingMovies.results));
    } catch (e) {
      emit(NowPlayingErrorState(errorMessage: e.toString()));
    }
  }
}
