import 'package:cybnix_test/core/services/network/dio_request_handler.dart';
import 'package:cybnix_test/core/services/network/http_constants.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_model.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/products_model.dart';

class HomeDatasource {
  Future<List<BannersModel>?> getBanners() async {
    List<BannersModel>? response;
    var isSuccess;
    DioRequestHandler requestHandler = DioRequestHandler();
    isSuccess = await requestHandler.getRequest(HttpConstants.getBanners, {});
    if (isSuccess) {
      print(requestHandler.responseBody);
      response = (requestHandler.responseBody as List)
          .map((e) => BannersModel.fromJson(e))
          .toList();
    }
    return response;
  }

  Future<List<AllProductsModel>?> getProducts() async {
    List<AllProductsModel>? response;
    var isSuccess;
    DioRequestHandler requestHandler = DioRequestHandler();
    isSuccess = await requestHandler.getRequest(HttpConstants.getProducts, {});
    if (isSuccess) {
      print(requestHandler.responseBody);
      response = (requestHandler.responseBody as List)
          .map((e) => AllProductsModel.fromJson(e))
          .toList();
    }
    return response;
  }

  Future<List<AllProductsModel>?> searchProduct(String searchString) async {
    List<AllProductsModel>? response;
    var isSuccess;
    DioRequestHandler requestHandler = DioRequestHandler();
    isSuccess = await requestHandler.postRequest(
      "${HttpConstants.searchProduct}${searchString}",
      {},
    );
    if (isSuccess) {
      print(requestHandler.responseBody);
      response = (requestHandler.responseBody as List)
          .map((e) => AllProductsModel.fromJson(e))
          .toList();
    }
    return response;
  }
}
