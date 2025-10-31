import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/repositories/home_interface.dart';

class GetBannersUsecase {
  HomeInterface repository;
  GetBannersUsecase({required this.repository});

  Future<List<BannersEntity>?> call() async {
    return await repository.getBanners();
  }
}
