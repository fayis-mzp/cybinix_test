part of 'home_holder_bloc.dart';

class HomeHolderState {
  int index;
  HomeHolderState({this.index = 0});
  HomeHolderState copyWith({int? index}) {
    return HomeHolderState(index: index ?? this.index);
  }
}
