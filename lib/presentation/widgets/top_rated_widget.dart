import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/logic/top_rated/cubit.dart';
import 'package:netflix/logic/top_rated/state.dart';

class TopRatedWidget extends StatelessWidget {
  const TopRatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopRatedCubit, TopRatedStates>(
      builder: (context, state) {
        if (state is TopRatedLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is TopRatedErrorState) {
          return Center(
            child: Text(
              state.errorMessage,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          );
        } else if (state is TopRatedSuccessState) {
          return Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Top Rated",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.resultsList!.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: SizedBox(
                        width: 100,
                        child: Image.network(
                          fit: BoxFit.fill,
                          "https://image.tmdb.org/t/p/w500${state.resultsList![index].backdropPath}",
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }
        return SizedBox();
      },
    );
  }
}
