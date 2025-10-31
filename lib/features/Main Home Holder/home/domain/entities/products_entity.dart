class AllProductsEntity {
  int? id;
  // List<Null>? variations;
  bool? inWishlist;
  num? avgRating;
  List<String>? images;
  bool? variationExists;
  num? salePrice;
  String? name;
  String? description;
  String? caption;
  String? featuredImage;
  num? mrp;
  int? stock;
  bool? isActive;
  String? discount;
  String? createdDate;
  String? productType;
  dynamic showingOrder;
  String? variationName;
  int? category;
  num? taxRate;

  AllProductsEntity({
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
