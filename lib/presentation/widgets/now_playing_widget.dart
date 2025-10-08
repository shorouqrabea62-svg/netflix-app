import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix/logic/now_playing/cubit.state.dart';
import 'package:netflix/logic/now_playing/state.dart';

class NowPlayingWidget extends StatelessWidget {
  const NowPlayingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NowPlayingCubit, NowPlayingStates>(
      builder: (context, state) {
        if (state is NowPlayingLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is NowPlayingErrorState) {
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
        } else if (state is NowPlayingSuccessState) {
          return Stack(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 230,
                  autoPlay: true,
                  enlargeCenterPage: true,
                ),
                items: state.resultsList!.map((element) {
                  return Image.network(
                    fit: BoxFit.fill,
                    "https://image.tmdb.org/t/p/w500${element.backdropPath}",
                  );
                }).toList(),
              ),
              Positioned(
                top: 190,
                left: 90,
                child: Row(
                  spacing: 6,
                  children: [
                    Icon(
                      Icons.fiber_manual_record,
                      color: Colors.red,
                      size: 25,
                    ),
                    Text(
                      "NOW PLAYING",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ],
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
