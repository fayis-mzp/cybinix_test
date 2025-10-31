part of 'wish_list_bloc.dart';

class WishListEvent {}

class AddOrRemoveWishListEvent extends WishListEvent {
  String? image;
  String? oldPrice;
  num? price;
  num? rating;
  String? name;
  int productId;
  AddOrRemoveWishListEvent({
    required this.productId,
    this.image,
    this.oldPrice,
    this.price,
    this.rating,
    this.name,
  });
}
