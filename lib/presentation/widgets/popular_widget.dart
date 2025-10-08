import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/logic/popular/cubit.dart';
import 'package:netflix/logic/popular/state.dart';

class PopularWidget extends StatelessWidget {
  const PopularWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularCubit, PopularStates>(
      builder: (context, state) {
        if (state is PopularLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is PopularErrorState) {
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
        } else if (state is PopularSuccessState) {
          return Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Popular on Netflix",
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
