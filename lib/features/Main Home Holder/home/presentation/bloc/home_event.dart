part of 'home_bloc.dart';

class HomeEvent {}

class GetBannersEvent extends HomeEvent {}

class GetAllProductsEvent extends HomeEvent {}

class SearchProductsEvent extends HomeEvent {
  String? searchString;
  SearchProductsEvent({this.searchString});
}
