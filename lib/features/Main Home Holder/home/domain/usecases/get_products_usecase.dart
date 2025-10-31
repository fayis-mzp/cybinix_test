import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/repositories/home_interface.dart';

class GetProductsUsecase {
  HomeInterface repository;
  GetProductsUsecase({required this.repository});

  Future<List<AllProductsEntity>?> call() async {
    return await repository.getProducts();
  }
}
