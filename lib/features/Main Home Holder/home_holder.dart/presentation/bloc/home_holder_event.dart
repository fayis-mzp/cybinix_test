part of 'home_holder_bloc.dart';

class HomeHolderEvent {}

class IndexChangeEvent extends HomeHolderEvent {
  int? index;
  IndexChangeEvent({this.index = 0});
}
