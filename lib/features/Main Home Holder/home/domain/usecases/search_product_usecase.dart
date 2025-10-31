import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/repositories/home_interface.dart';

class SearchProductUsecase {
  HomeInterface repository;
  SearchProductUsecase({required this.repository});

  Future<List<AllProductsEntity>?> call(String searchString) async {
    return await repository.searchProduct(searchString);
  }
}
