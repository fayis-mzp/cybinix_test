class BannersEntity {
  int? id;
  // Null? product;
  CategoryEntity? category;
  String? name;
  String? image;
  int? showingOrder;

  BannersEntity({
    this.id,
    // this.product,
    this.category,
    this.name,
    this.image,
    this.showingOrder,
  });
}

class CategoryEntity {
  int? id;
  String? name;
  String? image;
  bool? isActive;
  int? showingOrder;
  String? slug;
  List<ProductsEntity>? products;
  dynamic hexcode1;
  dynamic hexcode2;

  CategoryEntity({
    this.id,
    this.name,
    this.image,
    this.isActive,
    this.showingOrder,
    this.slug,
    this.products,
    this.hexcode1,
    this.hexcode2,
  });
}

class ProductsEntity {
  int? id;
  // List<Null>? variations;
  bool? inWishlist;
  int? avgRating;
  List<String>? images;
  bool? variationExists;
  int? salePrice;
  String? name;
  String? description;
  String? caption;
  String? featuredImage;
  int? mrp;
  int? stock;
  bool? isActive;
  String? discount;
  String? createdDate;
  String? productType;
  dynamic showingOrder;
  String? variationName;
  int? category;
  int? taxRate;

  ProductsEntity({
    this.id,
    // this.variations,
    this.inWishlist,
    this.avgRating,
    this.images,
    this.variationExists,
    this.salePrice,
    this.name,
    this.description,
    this.caption,
    this.featuredImage,
    this.mrp,
    this.stock,
    this.isActive,
    this.discount,
    this.createdDate,
    this.productType,
    this.showingOrder,
    this.variationName,
    this.category,
    this.taxRate,
  });
}
