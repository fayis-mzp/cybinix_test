part of 'wish_list_bloc.dart';

class WishListState {
  List<ProductsEntity> wishList;
  WishListState({this.wishList = const []});

  WishListState copyWith({List<ProductsEntity>? wishList}) {
    return WishListState(wishList: wishList ?? this.wishList);
  }
}
