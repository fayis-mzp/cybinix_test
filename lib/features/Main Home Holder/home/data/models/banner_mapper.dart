import 'package:auto_mappr_annotation/auto_mappr_annotation.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_model.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart';

import 'banner_mapper.auto_mappr.dart';

@AutoMappr([
  MapType<BannersModel, BannersEntity>(),
  MapType<CategoryModel, CategoryEntity>(),
  MapType<ProductsModel, ProductsEntity>(),
])
class BannersMappr extends $BannersMappr {}
