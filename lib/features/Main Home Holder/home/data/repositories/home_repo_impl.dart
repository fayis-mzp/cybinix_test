import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/datasources/home_datasource.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_model.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/products_mapper.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/repositories/home_interface.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/products_model.dart';

class HomeRepoImpl implements HomeInterface {
  HomeDatasource homeDatasource;
  HomeRepoImpl({required this.homeDatasource});

  @override
  Future<List<BannersEntity>?> getBanners() async {
    List<BannersModel>? bannersModelList = await homeDatasource.getBanners();
    BannersMappr mappr = BannersMappr();
    List<BannersEntity> entityList = [];
    bannersModelList?.forEach((val) {
      BannersEntity data = mappr.convert(val);
      entityList.add(data);
    });

    return entityList;
  }

  @override
  Future<List<AllProductsEntity>?> getProducts() async {
    List<AllProductsModel>? productModelList = await homeDatasource
        .getProducts();
    List<AllProductsEntity> entityList = [];
    ProductsMappr mappr = ProductsMappr();
    productModelList?.forEach((val) {
      AllProductsEntity data = mappr.convert(val);
      entityList.add(data);
    });

    return entityList;
  }

  @override
  Future<List<AllProductsEntity>?> searchProduct(String searchString) async {
    List<AllProductsModel>? productModelList = await homeDatasource
        .searchProduct(searchString);
    List<AllProductsEntity> entityList = [];
    ProductsMappr mappr = ProductsMappr();
    productModelList?.forEach((val) {
      AllProductsEntity data = mappr.convert(val);
      entityList.add(data);
    });

    return entityList;
  }
}
