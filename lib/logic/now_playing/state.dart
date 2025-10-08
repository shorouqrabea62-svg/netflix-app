import 'package:netflix/data/home_models/movies_model.dart.dart';

class NowPlayingStates {}

class NowPlayingInitialState extends NowPlayingStates {}

class NowPlayingLoadingState extends NowPlayingStates {}

class NowPlayingSuccessState extends NowPlayingStates {
  List<Results> ?resultsList;
  NowPlayingSuccessState({required this.resultsList});
}

class NowPlayingErrorState extends NowPlayingStates {
  final String errorMessage;
  NowPlayingErrorState({required this.errorMessage});
}
