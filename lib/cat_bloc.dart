import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class RandomCatState {}

class RandomCatStateInitial extends RandomCatState {}

class RandomCatStateSuccess extends RandomCatState {
  final RandomCatResponse data;
  RandomCatStateSuccess(this.data);
}

class RandomCatStateLoading extends RandomCatState {

}

class RandomCatStateError extends RandomCatState {}

abstract class RandomCatEvent {}

class RandomCatLoadEvent extends RandomCatEvent {}

class RandomCatBloc extends Bloc<RandomCatEvent, RandomCatState> {
  final dio = Dio();
  RandomCatBloc() : super(RandomCatStateInitial()) {
    on<RandomCatLoadEvent>(_onRandomCatLoadEvent);
  }

  FutureOr<void> _onRandomCatLoadEvent(
    RandomCatLoadEvent event,
    Emitter<RandomCatState> emit,
  ) async {
    if(state is RandomCatStateLoading){
      return;
    }
    emit(RandomCatStateLoading());
    final response = await dio.get('https://api.thecatapi.com/v1/images/search');
    final randomCatResponse = RandomCatResponse.fromJson(response.data[0]);
    emit(RandomCatStateSuccess(randomCatResponse));
  }
}

class RandomCatResponse {
  final String id;
  final String url;
  final int width;
  final int height;

  static RandomCatResponse fromJson(Map<String, dynamic> jsonData) =>
      RandomCatResponse(
        jsonData["id"], 
        jsonData["url"],
        jsonData["width"],
        jsonData["height"]
      );

  const RandomCatResponse(this.id, this.url, this.width, this.height);
}