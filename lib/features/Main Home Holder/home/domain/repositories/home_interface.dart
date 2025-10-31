import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';

abstract class HomeInterface {
  Future<List<BannersEntity>?> getBanners();
  Future<List<AllProductsEntity>?> getProducts();
  Future<List<AllProductsEntity>?> searchProduct(String searchString);
}
