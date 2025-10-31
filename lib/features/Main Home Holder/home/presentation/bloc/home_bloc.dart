import 'package:bloc/bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/get_banners_usecase.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/get_products_usecase.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/search_product_usecase.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  GetBannersUsecase getBannersUsecase;
  GetProductsUsecase getProductsUsecase;
  SearchProductUsecase searchProductUsecase;
  HomeBloc({
    required this.getBannersUsecase,
    required this.getProductsUsecase,
    required this.searchProductUsecase,
  }) : super(HomeState()) {
    on<GetBannersEvent>(getBanner);
    on<GetAllProductsEvent>(getAllProducts);
    on<SearchProductsEvent>(searchProducts);
  }

  getBanner(GetBannersEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(bannersLoad: true));
    List<BannersEntity>? bannerList = await getBannersUsecase.call();
    emit(state.copyWith(bannerList: bannerList ?? [], bannersLoad: false));
  }

  getAllProducts(GetAllProductsEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(allProductsLoad: true));
    List<AllProductsEntity>? productsList = await getProductsUsecase.call();
    emit(state.copyWith(allProductsList: productsList, allProductsLoad: false));
  }

  searchProducts(SearchProductsEvent event, Emitter<HomeState> emit) async {
    List<AllProductsEntity>? searchList = await searchProductUsecase.call(
      event.searchString ?? "",
    );
    emit(state.copyWith(searchProducts: searchList));
  }
}
