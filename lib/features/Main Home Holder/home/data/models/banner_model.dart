class BannersModel {
  int? id;
  // Null? product;
  CategoryModel? category;
  String? name;
  String? image;
  int? showingOrder;

  BannersModel({
    this.id,
    // this.product,
    this.category,
    this.name,
    this.image,
    this.showingOrder,
  });

  BannersModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    // product = json['product'];
    category = json['category'] != null
        ? new CategoryModel.fromJson(json['category'])
        : null;
    name = json['name'];
    image = json['image'];
    showingOrder = json['showing_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    // data['product'] = this.product;
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    data['name'] = this.name;
    data['image'] = this.image;
    data['showing_order'] = this.showingOrder;
    return data;
  }
}

class CategoryModel {
  int? id;
  String? name;
  String? image;
  bool? isActive;
  int? showingOrder;
  String? slug;
  List<ProductsModel>? products;
  dynamic hexcode1;
  dynamic hexcode2;

  CategoryModel({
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

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    isActive = json['is_active'];
    showingOrder = json['showing_order'];
    slug = json['slug'];
    if (json['products'] != null) {
      products = <ProductsModel>[];
      json['products'].forEach((v) {
        products!.add(new ProductsModel.fromJson(v));
      });
    }
    hexcode1 = json['hexcode_1'];
    hexcode2 = json['hexcode_2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    data['is_active'] = this.isActive;
    data['showing_order'] = this.showingOrder;
    data['slug'] = this.slug;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    data['hexcode_1'] = this.hexcode1;
    data['hexcode_2'] = this.hexcode2;
    return data;
  }
}

class ProductsModel {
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

  ProductsModel({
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

  ProductsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    // if (json['variations'] != null) {
    //   variations = <Null>[];
    //   json['variations'].forEach((v) {
    //     variations!.add(new Null.fromJson(v));
    //   });
    // }
    inWishlist = json['in_wishlist'];
    avgRating = json['avg_rating'];
    images = json['images'].cast<String>();
    variationExists = json['variation_exists'];
    salePrice = json['sale_price'];
    name = json['name'];
    description = json['description'];
    caption = json['caption'];
    featuredImage = json['featured_image'];
    mrp = json['mrp'];
    stock = json['stock'];
    isActive = json['is_active'];
    discount = json['discount'];
    createdDate = json['created_date'];
    productType = json['product_type'];
    showingOrder = json['showing_order'];
    variationName = json['variation_name'];
    category = json['category'];
    taxRate = json['tax_rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    // if (this.variations != null) {
    //   data['variations'] = this.variations!.map((v) => v.toJson()).toList();
    // }
    data['in_wishlist'] = this.inWishlist;
    data['avg_rating'] = this.avgRating;
    data['images'] = this.images;
    data['variation_exists'] = this.variationExists;
    data['sale_price'] = this.salePrice;
    data['name'] = this.name;
    data['description'] = this.description;
    data['caption'] = this.caption;
    data['featured_image'] = this.featuredImage;
    data['mrp'] = this.mrp;
    data['stock'] = this.stock;
    data['is_active'] = this.isActive;
    data['discount'] = this.discount;
    data['created_date'] = this.createdDate;
    data['product_type'] = this.productType;
    data['showing_order'] = this.showingOrder;
    data['variation_name'] = this.variationName;
    data['category'] = this.category;
    data['tax_rate'] = this.taxRate;
    return data;
  }
}
