

class GetProductDetailsModel {
  GetProductDetailsModel({
    required this.error,
    required this.message,
    required this.data,
  });
  late final String error;
  late final String message;
  late final ProductDetailsData data;

  GetProductDetailsModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = ProductDetailsData.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data.toJson();
    return _data;
  }
}
class ProductDetailsData  {
  ProductDetailsData({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.prodQty,
    required this.soldOut,
    required this.ingredients,
    required this.variantDataArray,
    required this.containsData,
    required this.contains,
    required this.foodAddons,
    required this.addonsDataArray,
    required this.catId,
    required this.catName,
    required this.type,
    required this.makemyown,
    required this.chooseNumberItems,
    required this.isTakeAway,
    required this.isHaveInHere,
  });
  late final int id;
  late final String name;
  late final String imagePath;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int prodQty;
  late final int soldOut;
  late final List<String> ingredients;
  late final List<VariantDataArray> variantDataArray;
  late final List<String> containsData;
  late final String contains;
  late final String foodAddons;
  late final List<AddonsDataArray> addonsDataArray;
  late final int catId;
  late final String catName;
  late final String type;
  late final int makemyown;
  late final int chooseNumberItems;
  late final int isTakeAway;
  late final int isHaveInHere;

  ProductDetailsData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    price = json['price'];
    discountprice = json['discountprice'];
    desc = json['desc'];
    prodQty = json['prod_qty'];
    soldOut = json['sold_out'];
    ingredients = List.castFrom<dynamic, String>(json['ingredients']);
    variantDataArray = List.from(json['variantDataArray']).map((e)=>VariantDataArray.fromJson(e)).toList();
    containsData = List.castFrom<dynamic, String>(json['contains_data']);
    contains = json['contains'];
    foodAddons = json['food_addons'];
    addonsDataArray = List.from(json['addonsDataArray']).map((e)=>AddonsDataArray.fromJson(e)).toList();
    catId = json['cat_id'];
    catName = json['cat_name'];
    type = json['type'];
    makemyown = json['makemyown'];
    chooseNumberItems = json['choose_number_items'];
    isTakeAway = json['is_take_away'];
    isHaveInHere = json['is_have_in_here'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['image_path'] = imagePath;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['prod_qty'] = prodQty;
    _data['sold_out'] = soldOut;
    _data['ingredients'] = ingredients;
    _data['variantDataArray'] = variantDataArray.map((e)=>e.toJson()).toList();
    _data['contains_data'] = containsData;
    _data['contains'] = contains;
    _data['food_addons'] = foodAddons;
    _data['addonsDataArray'] = addonsDataArray.map((e)=>e.toJson()).toList();
    _data['cat_id'] = catId;
    _data['cat_name'] = catName;
    _data['type'] = type;
    _data['makemyown'] = makemyown;
    _data['choose_number_items'] = chooseNumberItems;
    _data['is_take_away'] = isTakeAway;
    _data['is_have_in_here'] = isHaveInHere;
    return _data;
  }
}
class VariantDataArray {
  VariantDataArray({
    required this.variantName,
    required this.variantDetail,
  });
  late final String variantName;
  late final List<VariantDetail> variantDetail;

  VariantDataArray.fromJson(Map<String, dynamic> json){
    variantName = json['variant_name'];
    variantDetail = List.from(json['variant_detail']).map((e)=>VariantDetail.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['variant_name'] = variantName;
    _data['variant_detail'] = variantDetail.map((e)=>e.toJson()).toList();
    return _data;
  }
}


class VariantDetail {
  VariantDetail({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.food,
    required this.name,
    required this.variantType,
    required this.imageid,
    required this.price,
    required this.dprice,
    required this.prodQty,
    this.prodSku,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final int food;
  late final String name;
  late final String variantType;
  late final int imageid;
  late final String price;
  late final String dprice;
  late final int prodQty;
  late final String? prodSku;

  VariantDetail.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    food = json['food'];
    name = json['name'];
    variantType = json['variant_type'];
    imageid = json['imageid'];
    price = json['price'];
    dprice = json['dprice'];
    prodQty = json['prod_qty'];
    prodSku = null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['food'] = food;
    _data['name'] = name;
    _data['variant_type'] = variantType;
    _data['imageid'] = imageid;
    _data['price'] = price;
    _data['dprice'] = dprice;
    _data['prod_qty'] = prodQty;
    _data['prod_sku'] = prodSku;
    return _data;
  }
}
class AddonsDataArray {
  AddonsDataArray({
    required this.addonsId,
    required this.addonsName,
    required this.addonsPrice,
  });
  late final int addonsId;
  late final String addonsName;
  late final String addonsPrice;

  AddonsDataArray.fromJson(Map<String, dynamic> json){
    addonsId = json['addons_id'];
    addonsName = json['addons_name'];
    addonsPrice = json['addons_price'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['addons_id'] = addonsId;
    _data['addons_name'] = addonsName;
    _data['addons_price'] = addonsPrice;
    return _data;
  }
}





