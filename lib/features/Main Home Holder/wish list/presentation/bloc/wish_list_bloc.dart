import 'package:bloc/bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';

part 'wish_list_event.dart';
part 'wish_list_state.dart';

class WishListBloc extends Bloc<WishListEvent, WishListState> {
  WishListBloc() : super(WishListState()) {
    on<AddOrRemoveWishListEvent>(addOrRemoveWishList);
  }

  addOrRemoveWishList(
    AddOrRemoveWishListEvent event,
    Emitter<WishListState> emit,
  ) {
    final List<ProductsEntity> updatedList = List.from(state.wishList);
    final index = updatedList.indexWhere(
      (product) => product.id == event.productId,
    );
    if (index != -1) {
      updatedList.removeAt(index);
    } else {
      updatedList.add(
        ProductsEntity(
          id: event.productId,
          featuredImage: event.image!,
          discount: event.oldPrice,
          name: event.name,
          avgRating: event.rating?.toInt(),
          salePrice: event.price?.toInt(),
        ),
      );
    }
    emit(state.copyWith(wishList: updatedList));
  }
}
