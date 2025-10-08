import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/data/home_models/movies_model.dart.dart';
import 'package:netflix/logic/popular/state.dart';

class PopularCubit extends Cubit<PopularStates> {
  final Dio dio = Dio();
  PopularCubit() : super(PopularInitialState());

  /// function to get now playing movies
  Future getPopularMovies() async {
    emit(PopularLoadingState());
    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/popular?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      final popularMovies = MoviesModel.fromJson(response.data);
      emit(PopularSuccessState(resultsList: popularMovies.results));
    } catch (e) {
      emit(PopularErrorState(errorMessage: e.toString()));
    }
  }
}
