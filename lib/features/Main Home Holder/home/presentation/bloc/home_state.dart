part of 'home_bloc.dart';

class HomeState {
  bool bannersLoad;
  List<BannersEntity> bannerList;
  List<AllProductsEntity> allProductsList;
  bool allProductsLoad;
  List<AllProductsEntity> searchProducts;
  HomeState({
    this.bannersLoad = true,
    this.bannerList = const [],
    this.allProductsList = const [],
    this.allProductsLoad = true,
    this.searchProducts = const [],
  });

  HomeState copyWith({
    bool? bannersLoad,
    List<BannersEntity>? bannerList,
    List<AllProductsEntity>? allProductsList,
    bool? allProductsLoad,
    List<AllProductsEntity>? searchProducts,
  }) {
    return HomeState(
      bannersLoad: bannersLoad ?? this.bannersLoad,
      bannerList: bannerList ?? this.bannerList,
      allProductsList: allProductsList ?? this.allProductsList,
      allProductsLoad: allProductsLoad ?? this.allProductsLoad,
      searchProducts: searchProducts ?? this.searchProducts,
    );
  }
}
