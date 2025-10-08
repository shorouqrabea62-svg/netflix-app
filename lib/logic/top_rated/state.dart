import 'package:netflix/data/home_models/movies_model.dart.dart';

class TopRatedStates {}

class TopRatedInitialState extends TopRatedStates {}

class TopRatedLoadingState extends TopRatedStates {}

class TopRatedSuccessState extends TopRatedStates {
  List<Results> ?resultsList;
  TopRatedSuccessState({required this.resultsList});
}

class TopRatedErrorState extends TopRatedStates {
  final String errorMessage;
  TopRatedErrorState({required this.errorMessage});
}
