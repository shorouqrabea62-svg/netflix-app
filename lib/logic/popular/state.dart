import 'package:netflix/data/home_models/movies_model.dart.dart';

class PopularStates {}

class PopularInitialState extends PopularStates {}

class PopularLoadingState extends PopularStates {}

class PopularSuccessState extends PopularStates {
  List<Results> ?resultsList;
  PopularSuccessState({required this.resultsList});
}

class PopularErrorState extends PopularStates {
  final String errorMessage;
  PopularErrorState({required this.errorMessage});
}
