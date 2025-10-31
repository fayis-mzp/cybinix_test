// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// AutoMapprGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_cast, unused_local_variable

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_mappr_annotation/auto_mappr_annotation.dart' as _i1;
import 'package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_model.dart'
    as _i2;
import 'package:cybnix_test/features/Main%20Home%20Holder/home/domain/entities/banner_entity.dart'
    as _i3;

/// {@template package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
/// Available mappings:
/// - `BannersModel` → `BannersEntity`.
/// - `CategoryModel` → `CategoryEntity`.
/// - `ProductsModel` → `ProductsEntity`.
/// {@endtemplate}
class $BannersMappr implements _i1.AutoMapprInterface {
  const $BannersMappr();

  Type _typeOf<T>() => T;

  List<_i1.AutoMapprInterface> get _delegates => const [];

  /// {@macro AutoMapprInterface:canConvert}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  bool canConvert<SOURCE, TARGET>({bool recursive = true}) {
    final sourceTypeOf = _typeOf<SOURCE>();
    final targetTypeOf = _typeOf<TARGET>();
    if ((sourceTypeOf == _typeOf<_i2.BannersModel>() ||
            sourceTypeOf == _typeOf<_i2.BannersModel?>()) &&
        (targetTypeOf == _typeOf<_i3.BannersEntity>() ||
            targetTypeOf == _typeOf<_i3.BannersEntity?>())) {
      return true;
    }
    if ((sourceTypeOf == _typeOf<_i2.CategoryModel>() ||
            sourceTypeOf == _typeOf<_i2.CategoryModel?>()) &&
        (targetTypeOf == _typeOf<_i3.CategoryEntity>() ||
            targetTypeOf == _typeOf<_i3.CategoryEntity?>())) {
      return true;
    }
    if ((sourceTypeOf == _typeOf<_i2.ProductsModel>() ||
            sourceTypeOf == _typeOf<_i2.ProductsModel?>()) &&
        (targetTypeOf == _typeOf<_i3.ProductsEntity>() ||
            targetTypeOf == _typeOf<_i3.ProductsEntity?>())) {
      return true;
    }
    if (recursive) {
      for (final mappr in _delegates) {
        if (mappr.canConvert<SOURCE, TARGET>()) {
          return true;
        }
      }
    }
    return false;
  }

  /// {@macro AutoMapprInterface:convert}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  TARGET convert<SOURCE, TARGET>(SOURCE? model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return _convert(model)!;
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convert(model)!;
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:tryConvert}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  TARGET? tryConvert<SOURCE, TARGET>(
    SOURCE? model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return _safeConvert(model, onMappingError: onMappingError);
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvert(model, onMappingError: onMappingError);
      }
    }

    return null;
  }

  /// {@macro AutoMapprInterface:convertIterable}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  Iterable<TARGET> convertIterable<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return model.map<TARGET>((item) => _convert(item)!);
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertIterable(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into Iterable.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  Iterable<TARGET?> tryConvertIterable<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return model.map<TARGET?>(
        (item) => _safeConvert(item, onMappingError: onMappingError),
      );
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertIterable(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:convertList}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  List<TARGET> convertList<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return convertIterable<SOURCE, TARGET>(model).toList();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertList(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into List.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  List<TARGET?> tryConvertList<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return tryConvertIterable<SOURCE, TARGET>(
        model,
        onMappingError: onMappingError,
      ).toList();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertList(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// {@macro AutoMapprInterface:convertSet}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  Set<TARGET> convertSet<SOURCE, TARGET>(Iterable<SOURCE?> model) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return convertIterable<SOURCE, TARGET>(model).toSet();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.convertSet(model);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  /// For iterable items, converts from SOURCE to TARGET if such mapping is configured, into Set.
  ///
  /// When an item in the source iterable is null, uses `whenSourceIsNull` if defined or null
  ///
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  Set<TARGET?> tryConvertSet<SOURCE, TARGET>(
    Iterable<SOURCE?> model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (canConvert<SOURCE, TARGET>(recursive: false)) {
      return tryConvertIterable<SOURCE, TARGET>(
        model,
        onMappingError: onMappingError,
      ).toSet();
    }
    for (final mappr in _delegates) {
      if (mappr.canConvert<SOURCE, TARGET>()) {
        return mappr.tryConvertSet(model, onMappingError: onMappingError);
      }
    }

    throw Exception('No ${_typeOf<SOURCE>()} -> ${_typeOf<TARGET>()} mapping.');
  }

  TARGET? _convert<SOURCE, TARGET>(
    SOURCE? model, {
    bool canReturnNull = false,
  }) {
    final sourceTypeOf = _typeOf<SOURCE>();
    final targetTypeOf = _typeOf<TARGET>();
    if ((sourceTypeOf == _typeOf<_i2.BannersModel>() ||
            sourceTypeOf == _typeOf<_i2.BannersModel?>()) &&
        (targetTypeOf == _typeOf<_i3.BannersEntity>() ||
            targetTypeOf == _typeOf<_i3.BannersEntity?>())) {
      if (canReturnNull && model == null) {
        return null;
      }
      return (_map__i2$BannersModel_To__i3$BannersEntity(
            (model as _i2.BannersModel?),
          )
          as TARGET);
    }
    if ((sourceTypeOf == _typeOf<_i2.CategoryModel>() ||
            sourceTypeOf == _typeOf<_i2.CategoryModel?>()) &&
        (targetTypeOf == _typeOf<_i3.CategoryEntity>() ||
            targetTypeOf == _typeOf<_i3.CategoryEntity?>())) {
      if (canReturnNull && model == null) {
        return null;
      }
      return (_map__i2$CategoryModel_To__i3$CategoryEntity(
            (model as _i2.CategoryModel?),
          )
          as TARGET);
    }
    if ((sourceTypeOf == _typeOf<_i2.ProductsModel>() ||
            sourceTypeOf == _typeOf<_i2.ProductsModel?>()) &&
        (targetTypeOf == _typeOf<_i3.ProductsEntity>() ||
            targetTypeOf == _typeOf<_i3.ProductsEntity?>())) {
      if (canReturnNull && model == null) {
        return null;
      }
      return (_map__i2$ProductsModel_To__i3$ProductsEntity(
            (model as _i2.ProductsModel?),
          )
          as TARGET);
    }
    throw Exception('No ${model.runtimeType} -> $targetTypeOf mapping.');
  }

  TARGET? _safeConvert<SOURCE, TARGET>(
    SOURCE? model, {
    void Function(Object error, StackTrace stackTrace, SOURCE? source)?
    onMappingError,
  }) {
    if (!useSafeMapping<SOURCE, TARGET>()) {
      return _convert(model, canReturnNull: true);
    }
    try {
      return _convert(model, canReturnNull: true);
    } catch (e, s) {
      onMappingError?.call(e, s, model);
      return null;
    }
  }

  /// {@macro AutoMapprInterface:useSafeMapping}
  /// {@macro package:cybnix_test/features/Main%20Home%20Holder/home/data/models/banner_mapper.dart}
  @override
  bool useSafeMapping<SOURCE, TARGET>() {
    return false;
  }

  _i3.BannersEntity _map__i2$BannersModel_To__i3$BannersEntity(
    _i2.BannersModel? input,
  ) {
    final model = input;
    if (model == null) {
      throw Exception(
        r'Mapping BannersModel → BannersEntity failed because BannersModel was null, and no default value was provided. '
        r'Consider setting the whenSourceIsNull parameter on the MapType<BannersModel, BannersEntity> to handle null values during mapping.',
      );
    }
    return _i3.BannersEntity(
      id: model.id,
      category: _map__i2$CategoryModel_To__i3$CategoryEntity_Nullable(
        model.category,
      ),
      name: model.name,
      image: model.image,
      showingOrder: model.showingOrder,
    );
  }

  _i3.CategoryEntity _map__i2$CategoryModel_To__i3$CategoryEntity(
    _i2.CategoryModel? input,
  ) {
    final model = input;
    if (model == null) {
      throw Exception(
        r'Mapping CategoryModel → CategoryEntity failed because CategoryModel was null, and no default value was provided. '
        r'Consider setting the whenSourceIsNull parameter on the MapType<CategoryModel, CategoryEntity> to handle null values during mapping.',
      );
    }
    return _i3.CategoryEntity(
      id: model.id,
      name: model.name,
      image: model.image,
      isActive: model.isActive,
      showingOrder: model.showingOrder,
      slug: model.slug,
      products: model.products
          ?.map<_i3.ProductsEntity>(
            (value) => _map__i2$ProductsModel_To__i3$ProductsEntity(value),
          )
          .toList(),
      hexcode1: model.hexcode1,
      hexcode2: model.hexcode2,
    );
  }

  _i3.ProductsEntity _map__i2$ProductsModel_To__i3$ProductsEntity(
    _i2.ProductsModel? input,
  ) {
    final model = input;
    if (model == null) {
      throw Exception(
        r'Mapping ProductsModel → ProductsEntity failed because ProductsModel was null, and no default value was provided. '
        r'Consider setting the whenSourceIsNull parameter on the MapType<ProductsModel, ProductsEntity> to handle null values during mapping.',
      );
    }
    return _i3.ProductsEntity(
      id: model.id,
      inWishlist: model.inWishlist,
      avgRating: model.avgRating,
      images: model.images,
      variationExists: model.variationExists,
      salePrice: model.salePrice,
      name: model.name,
      description: model.description,
      caption: model.caption,
      featuredImage: model.featuredImage,
      mrp: model.mrp,
      stock: model.stock,
      isActive: model.isActive,
      discount: model.discount,
      createdDate: model.createdDate,
      productType: model.productType,
      showingOrder: model.showingOrder,
      variationName: model.variationName,
      category: model.category,
      taxRate: model.taxRate,
    );
  }

  _i3.CategoryEntity? _map__i2$CategoryModel_To__i3$CategoryEntity_Nullable(
    _i2.CategoryModel? input,
  ) {
    final model = input;
    if (model == null) {
      return null;
    }
    return _i3.CategoryEntity(
      id: model.id,
      name: model.name,
      image: model.image,
      isActive: model.isActive,
      showingOrder: model.showingOrder,
      slug: model.slug,
      products: model.products
          ?.map<_i3.ProductsEntity>(
            (value) => _map__i2$ProductsModel_To__i3$ProductsEntity(value),
          )
          .toList(),
      hexcode1: model.hexcode1,
      hexcode2: model.hexcode2,
    );
  }
}
