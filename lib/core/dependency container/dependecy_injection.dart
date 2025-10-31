import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/datasources/home_datasource.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/repositories/home_repo_impl.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/repositories/home_interface.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/get_banners_usecase.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/get_products_usecase.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/usecases/search_product_usecase.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/bloc/home_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/bloc/home_holder_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/bloc/profile_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/wish%20list/presentation/bloc/wish_list_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

GetIt sl = GetIt.instance;

Future<void> initializeDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton(sharedPreferences);

  // Auth

  sl.registerSingleton<AuthBloc>(AuthBloc());

  // Home Holder

  sl.registerSingleton<HomeHolderBloc>(HomeHolderBloc());

  // Home
  sl.registerSingleton(HomeDatasource());
  sl.registerSingleton<HomeInterface>(HomeRepoImpl(homeDatasource: sl()));
  sl.registerSingleton(GetBannersUsecase(repository: sl()));
  sl.registerSingleton(GetProductsUsecase(repository: sl()));
  sl.registerSingleton(SearchProductUsecase(repository: sl()));
  sl.registerSingleton<HomeBloc>(
    HomeBloc(
      getBannersUsecase: sl(),
      getProductsUsecase: sl(),
      searchProductUsecase: sl(),
    ),
  );

  // profile
  sl.registerSingleton<ProfileBloc>(ProfileBloc());

  // wishlist
  sl.registerSingleton<WishListBloc>(WishListBloc());
}
