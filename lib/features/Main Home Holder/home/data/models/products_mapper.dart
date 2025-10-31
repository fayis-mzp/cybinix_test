import 'package:auto_mappr_annotation/auto_mappr_annotation.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/products_model.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/products_entity.dart';

import 'products_mapper.auto_mappr.dart';

@AutoMappr([MapType<AllProductsModel, AllProductsEntity>()])
class ProductsMappr extends $ProductsMappr {}
