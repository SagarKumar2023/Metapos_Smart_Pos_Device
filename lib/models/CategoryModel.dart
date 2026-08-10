class CategoryModel {
  CategoryModel({
    required this.error,
    required this.message,
    required this.data,
    required this.otherData,
    required this.comboData,
    required this.halfNHalfData,
    required this.dealDataList,
    required this.specialDealDataList,
  });
  late final String error;
  late final String message;
  late final List<Data> data;
  late final List<OtherData> otherData;
  late final List<ComboData> comboData;
  late final List<HalfNHalfData> halfNHalfData;
  late final List<DealDataList> dealDataList;
  late final List<SpecialDealDataList> specialDealDataList;

  CategoryModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = List.from(json['data']).map((e)=>Data.fromJson(e)).toList();
    otherData = List.from(json['other_data']).map((e)=>OtherData.fromJson(e)).toList();
    comboData = List.from(json['combo_data']).map((e)=>ComboData.fromJson(e)).toList();
    halfNHalfData = List.from(json['half_n_half_data']).map((e)=>HalfNHalfData.fromJson(e)).toList();
    dealDataList = List.from(json['deal_data_list']).map((e)=>DealDataList.fromJson(e)).toList();
    specialDealDataList = List.from(json['special_deal_data_list']).map((e)=>SpecialDealDataList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data.map((e)=>e.toJson()).toList();
    _data['other_data'] = otherData.map((e)=>e.toJson()).toList();
    _data['combo_data'] = comboData.map((e)=>e.toJson()).toList();
    _data['half_n_half_data'] = halfNHalfData.map((e)=>e.toJson()).toList();
    _data['deal_data_list'] = dealDataList.map((e)=>e.toJson()).toList();
    _data['special_deal_data_list'] = specialDealDataList.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
    required this.id,
    required this.name,
    required this.type,
    required this.sequence,
    required this.subCategory,
    required this.bgColor,
  });
  late final int id;
  late final String name;
  late final String type;
  late final int sequence;
  late final List<SubCategory> subCategory;
  late final String bgColor;

  Data.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    type = json['type'];
    sequence = json['sequence'];
    subCategory = List.from(json['sub_category']).map((e)=>SubCategory.fromJson(e)).toList();
    bgColor = json['bg_color']??'';
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['type'] = type;
    _data['sequence'] = sequence;
    _data['sub_category'] = subCategory.map((e)=>e.toJson()).toList();
    _data['bg_color'] = bgColor;
    return _data;
  }
}

class SubCategory {
  SubCategory({
    required this.id,
    required this.name,
    required this.sequence,
    required this.type,
    required this.bgColor,
  });
  late final int id;
  late final String name;
  late final int sequence;
  late final String type;
  late final String bgColor;

  SubCategory.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    sequence = json['sequence'];
    type = json['type'];
    bgColor = json['bg_color'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['sequence'] = sequence;
    _data['type'] = type;
    _data['bg_color'] = bgColor;
    return _data;
  }
}

class OtherData {
  OtherData({
    required this.id,
    required this.name,
    required this.type,
    required this.sequence,
    required this.subCategoryNew,
    required this.foodList,
    required this.bgColor,
  });
  late final int id;
  late final String name;
  late final String type;
  late final int sequence;
  late final List<SubCategoryNew> subCategoryNew;
  late final List<FoodList> foodList;
  late final String bgColor;

  OtherData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    type = json['type'];
    sequence = json['sequence'];
    subCategoryNew = List.from(json['sub_category_new']).map((e)=>SubCategoryNew.fromJson(e)).toList();
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
    bgColor = json['bg_color']??' ';
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['type'] = type;
    _data['sequence'] = sequence;
    _data['sub_category_new'] = subCategoryNew.map((e)=>e.toJson()).toList();
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    _data['bg_color'] = bgColor;
    return _data;
  }
}

class SubCategoryNew {
  SubCategoryNew({
    required this.id,
    required this.name,
    required this.type,
    required this.sequence,
    required this.foodList,
    required this.bgColor,
  });
  late final int id;
  late final String name;
  late final String type;
  late final int sequence;
  late final List<FoodList> foodList;
  late final String bgColor;

  SubCategoryNew.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    type = json['type'];
    sequence = json['sequence'] ?? 0;
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
    bgColor = json['bg_color'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['type'] = type;
    _data['sequence'] = sequence;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    _data['bg_color'] = bgColor;
    return _data;
  }
}


class FoodList {
  FoodList({
    required this.id,
    this.oldId,
    required this.ownerId,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    this.imageid,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.restaurant,
    required this.category,
    required this.ingredients,
    required this.unit,
    required this.packageCount,
    required this.weight,
    required this.canDelivery,
    required this.stars,
    required this.published,
    required this.extras,
    required this.nutritions,
    this.contains,
    required this.sequence,
    required this.soldOut,
    this.images,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.chooseNumberItems,
    required this.isOwnProduct,
    required this.prodQty,
    required this.isTakeAway,
    required this.isHaveInHere,
    required this.inventoryOn,
    required this.prodSku,
    this.barcodeType,
    required this.productSegregatePrint,
    required this.isWeighingMachine,
    this.measurementUnits,
    this.unitType,
    this.gstTaxPercentage,
    this.foodType,
    this.bgColor,
    required this.purchaseCost,
    required this.profitMargin,
    required this.profitMarginPercentage,
    this.priceUpdateDate,
    this.productExpiryDate,
    required this.isVariantInventoryOff,
    required this.familyGroupId,
    required this.isCatering,
    required this.minimumQty,
    this.personText,
    required this.orderBeforeTime,
    required this.orderBeforeDay,
    required this.forDays,
    required this.isCouponNotApplied,
    required this.productKdsDevicesId,
    this.imagePath,
    required this.foodListWithDetails,
    required this.addonsDataArray,
    required this.containsData,
  });
  late final int id;
  late final Null oldId;
  late final int ownerId;
  late final String createdAt;
  late final String updatedAt;
  late final String name;
  late final Null imageid;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int restaurant;
  late final int category;
  late final String ingredients;
  late final String unit;
  late final int packageCount;
  late final int weight;
  late final int canDelivery;
  late final int stars;
  late final int published;
  late final int extras;
  late final int nutritions;
  late final Null contains;
  late final int sequence;
  late final int soldOut;
  late final Null images;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final int chooseNumberItems;
  late final int isOwnProduct;
  late final int prodQty;
  late final int isTakeAway;
  late final int isHaveInHere;
  late final int inventoryOn;
  late final String prodSku;
  late final String? barcodeType;
  late final String productSegregatePrint;
  late final int isWeighingMachine;
  late final String? measurementUnits;
  late final String? unitType;
  late final int? gstTaxPercentage;
  late final Null foodType;
  late final String? bgColor;
  late final String purchaseCost;
  late final String profitMargin;
  late final String profitMarginPercentage;
  late final Null priceUpdateDate;
  late final Null productExpiryDate;
  late final int isVariantInventoryOff;
  late final int familyGroupId;
  late final int isCatering;
  late final int minimumQty;
  late final Null personText;
  late final String orderBeforeTime;
  late final String orderBeforeDay;
  late final String forDays;
  late final int isCouponNotApplied;
  late final String productKdsDevicesId;
  late final Null imagePath;
  late final FoodListWithDetails foodListWithDetails;
  late final List<AddonsDataArray> addonsDataArray;
  late final List<String> containsData;

  FoodList.fromJson(Map<String, dynamic> json){
    id = json['id'] ?? 0;
    oldId = null;
    ownerId = json['owner_id'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    name = json['name'] ?? '';
    price = json['price'].toString();
    discountprice = json['discountprice'] ?? '';
    desc = json['desc'] ?? '';
    restaurant = json['restaurant'] ?? 0;
    category = json['category'] ?? 0;
    ingredients = json['ingredients'] ?? '';
    unit = json['unit'] ?? '';
    packageCount = json['packageCount'] ?? 0;
    weight = json['weight'] ?? 0;
    canDelivery = json['canDelivery'] ?? 0;
    stars = json['stars'] ?? 0;
    published = json['published'] ?? 0;
    extras = json['extras'] ?? 0;
    nutritions = json['nutritions'] ?? 0;
    contains = null;
    sequence = json['sequence'] ?? 0;

    // 💡 CRUCIAL FIXES FOR APIS HERE:
    soldOut = json['sold_out'] ?? 0;
    chooseNumberItems = json['choose_number_items'] ?? 0;
    prodQty = json['prod_qty'] ?? 0;

    showApp = json['show_app'] ?? 0;
    showWeb = json['show_web'] ?? 0;
    showPos = json['show_pos'] ?? 0;
    showQrcode = json['show_qrcode'] ?? 0;
    isOwnProduct = json['is_own_product'] ?? 0;
    isTakeAway = json['is_take_away'] ?? 0;
    isHaveInHere = json['is_have_in_here'] ?? 0;
    inventoryOn = json['inventory_on'] ?? 0;
    prodSku = json['prod_sku'] ?? '';
    productSegregatePrint = json['product_segregate_print'] ?? '';
    isWeighingMachine = json['is_weighing_machine'] ?? 0;
    purchaseCost = json['purchase_cost'] ?? '';
    profitMargin = json['profit_margin'] ?? '';
    profitMarginPercentage = json['profit_margin_percentage'] ?? '';
    isVariantInventoryOff = json['is_variant_inventory_off'] ?? 0;
    familyGroupId = json['family_group_id'] ?? 0;
    isCatering = json['is_catering'] ?? 0;
    minimumQty = json['minimum_qty'] ?? 0;
    orderBeforeTime = json['order_before_time'] ?? '';
    orderBeforeDay = json['order_before_day'] ?? '';
    forDays = json['for_days'] ?? '';
    isCouponNotApplied = json['is_coupon_not_applied'] ?? 0;
    productKdsDevicesId = json['product_kds_devices_id'] ?? '';

    if(json['food_list_with_details'] != null) {
      foodListWithDetails = FoodListWithDetails.fromJson(json['food_list_with_details']);
    }
    if(json['addonsDataArray'] != null){
      addonsDataArray = List.from(json['addonsDataArray']).map((e)=>AddonsDataArray.fromJson(e)).toList();
    }
    if(json['contains_data'] != null){
      containsData = List.castFrom<dynamic, String>(json['contains_data']);
    }
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['old_id'] = oldId;
    _data['owner_id'] = ownerId;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['name'] = name;
    _data['imageid'] = imageid;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['restaurant'] = restaurant;
    _data['category'] = category;
    _data['ingredients'] = ingredients;
    _data['unit'] = unit;
    _data['packageCount'] = packageCount;
    _data['weight'] = weight;
    _data['canDelivery'] = canDelivery;
    _data['stars'] = stars;
    _data['published'] = published;
    _data['extras'] = extras;
    _data['nutritions'] = nutritions;
    _data['contains'] = contains;
    _data['sequence'] = sequence;
    _data['sold_out'] = soldOut;
    _data['images'] = images;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['choose_number_items'] = chooseNumberItems;
    _data['is_own_product'] = isOwnProduct;
    _data['prod_qty'] = prodQty;
    _data['is_take_away'] = isTakeAway;
    _data['is_have_in_here'] = isHaveInHere;
    _data['inventory_on'] = inventoryOn;
    _data['prod_sku'] = prodSku;
    _data['barcode_type'] = barcodeType;
    _data['product_segregate_print'] = productSegregatePrint;
    _data['is_weighing_machine'] = isWeighingMachine;
    _data['measurement_units'] = measurementUnits;
    _data['unit_type'] = unitType;
    _data['gst_tax_percentage'] = gstTaxPercentage;
    _data['food_type'] = foodType;
    _data['bg_color'] = bgColor;
    _data['purchase_cost'] = purchaseCost;
    _data['profit_margin'] = profitMargin;
    _data['profit_margin_percentage'] = profitMarginPercentage;
    _data['price_update_date'] = priceUpdateDate;
    _data['product_expiry_date'] = productExpiryDate;
    _data['is_variant_inventory_off'] = isVariantInventoryOff;
    _data['family_group_id'] = familyGroupId;
    _data['is_catering'] = isCatering;
    _data['minimum_qty'] = minimumQty;
    _data['person_text'] = personText;
    _data['order_before_time'] = orderBeforeTime;
    _data['order_before_day'] = orderBeforeDay;
    _data['for_days'] = forDays;
    _data['is_coupon_not_applied'] = isCouponNotApplied;
    _data['product_kds_devices_id'] = productKdsDevicesId;
    _data['image_path'] = imagePath;
    _data['food_list_with_details'] = foodListWithDetails.toJson();
    _data['addonsDataArray'] = addonsDataArray;
    _data['contains_data'] = containsData;
    return _data;
  }
}

class FoodListWithDetails {
  FoodListWithDetails({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.soldOut,
    required this.prodQty,
    required this.isWeighingMachine,
    required this.inventoryOn,
    required this.isVariantInventoryOff,
    required this.ingredients,
    required this.variantDataArray,
    required this.containsData,
    required this.contains,
    required this.foodAddons,
    required this.addonsDataArray,
    required this.catId,
    required this.catName,
    required this.unitTypes,
    required this.measurementUnits,
    required this.type,
    required this.makemyown,
    required this.isTakeAway,
    required this.isHaveInHere,
    required this.chooseNumberItems,
    required this.gstTaxPercentage,
    required this.bgColor,
    required this.foodBundlePrices,
    required this.isCouponNotApplied,
    required this.familyGroupId,
  });
  late final int id;
  late final String name;
  late final String imagePath;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int soldOut;
  late final int prodQty;
  late final int isWeighingMachine;
  late final int inventoryOn;
  late final int isVariantInventoryOff;
  late final List<String> ingredients;
  late final List<VariantDataArray>? variantDataArray;
  late final List<String>? containsData;
  late final String contains;
  late final String foodAddons;
  late final List<AddonsDataArray>? addonsDataArray;
  late final int catId;
  late final String catName;
  late final String unitTypes;
  late final String measurementUnits;
  late final String type;
  late final int makemyown;
  late final int isTakeAway;
  late final int isHaveInHere;
  late final int chooseNumberItems;
  late final int gstTaxPercentage;
  late final String bgColor;
  late final List<dynamic> foodBundlePrices;
  late final int isCouponNotApplied;
  late final int familyGroupId;

  FoodListWithDetails.fromJson(Map<String, dynamic> json){
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    imagePath = json['image_path'] ?? '';
    price = json['price'] ?? '0';
    discountprice = json['discountprice'] ?? '0';
    desc = json['desc'] ?? '';

    // 💡 CRUCIAL FIXES FOR NESTED INTEGERS HERE:
    soldOut = json['sold_out'] ?? 0;
    prodQty = json['prod_qty'] ?? 0;
    isWeighingMachine = json['is_weighing_machine'] ?? 0;
    inventoryOn = json['inventory_on'] ?? 0;
    isVariantInventoryOff = json['is_variant_inventory_off'] ?? 0;
    makemyown = json['makemyown'] ?? 0;
    isTakeAway = json['is_take_away'] ?? 0;
    isHaveInHere = json['is_have_in_here'] ?? 0;
    chooseNumberItems = json['choose_number_items'] ?? 0;
    gstTaxPercentage = json['gst_tax_percentage'] ?? 0;
    isCouponNotApplied = json['is_coupon_not_applied'] ?? 0;
    familyGroupId = json['family_group_id'] ?? 0;
    catId = json['cat_id'] ?? 0;

    ingredients = List.castFrom<dynamic, String>(json['ingredients'] ?? []);
    if(json['variantDataArray'] != null) {
      variantDataArray = List.from(json['variantDataArray']).map((e)=>VariantDataArray.fromJson(e)).toList();
    } else {
      variantDataArray = [];
    }
    containsData = List.castFrom<dynamic, String>(json['contains_data'] ?? []);
    contains = json['contains'] ?? '';
    foodAddons = json['food_addons'] ?? '';
    if(json['addonsDataArray'] != null) {
      addonsDataArray = List.from(json['addonsDataArray']).map((e)=>AddonsDataArray.fromJson(e)).toList();
    } else {
      addonsDataArray = [];
    }
    catName = json['cat_name'] ?? '';
    unitTypes = json['unit_types'] ?? '';
    measurementUnits = json['measurement_units'] ?? '';
    type = json['type'] ?? '';
    bgColor = json['bg_color'] ?? '';
    foodBundlePrices = List.castFrom<dynamic, dynamic>(json['food_bundle_prices'] ?? []);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['image_path'] = imagePath;
    _data['price'] = price;
    _data['discountprice'] = discountprice;
    _data['desc'] = desc;
    _data['sold_out'] = soldOut;
    _data['prod_qty'] = prodQty;
    _data['is_weighing_machine'] = isWeighingMachine;
    _data['inventory_on'] = inventoryOn;
    _data['is_variant_inventory_off'] = isVariantInventoryOff;
    _data['ingredients'] = ingredients;
    _data['variantDataArray'] = variantDataArray!.map((e)=>e.toJson()).toList();
    _data['contains_data'] = containsData;
    _data['contains'] = contains;
    _data['food_addons'] = foodAddons;
    _data['addonsDataArray'] = addonsDataArray;
    _data['cat_id'] = catId;
    _data['cat_name'] = catName;
    _data['unit_types'] = unitTypes;
    _data['measurement_units'] = measurementUnits;
    _data['type'] = type;
    _data['makemyown'] = makemyown;
    _data['is_take_away'] = isTakeAway;
    _data['is_have_in_here'] = isHaveInHere;
    _data['choose_number_items'] = chooseNumberItems;
    _data['gst_tax_percentage'] = gstTaxPercentage;
    _data['bg_color'] = bgColor;
    _data['food_bundle_prices'] = foodBundlePrices;
    _data['is_coupon_not_applied'] = isCouponNotApplied;
    _data['family_group_id'] = familyGroupId;
    return _data;
  }
}

class ComboData {
  ComboData({
    required this.id,
    required this.name,
    required this.discount,
    required this.noOfItems,
    required this.amount,
    required this.desc,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.deafultProductId,
    required this.deafultProductName,
    required this.allCategory,
    required this.categoryList,
    required this.allFoods,
    required this.foodList,
  });
  late final int id;
  late final String name;
  late final String discount;
  late final int noOfItems;
  late final String amount;
  late final String desc;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final int deafultProductId;
  late final String deafultProductName;
  late final int allCategory;
  late final List<CategoryList> categoryList;
  late final int allFoods;
  late final List<FoodList> foodList;

  ComboData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    discount = json['discount'];
    noOfItems = json['no_of_items'];
    amount = json['amount'];
    desc = json['desc'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    deafultProductId = json['deafult_product_id'];
    deafultProductName = json['deafult_product_name'];
    allCategory = json['allCategory'];
    categoryList = List.from(json['Category_list']).map((e)=>CategoryList.fromJson(e)).toList();
    allFoods = json['allFoods'];
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['discount'] = discount;
    _data['no_of_items'] = noOfItems;
    _data['amount'] = amount;
    _data['desc'] = desc;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['deafult_product_id'] = deafultProductId;
    _data['deafult_product_name'] = deafultProductName;
    _data['allCategory'] = allCategory;
    _data['Category_list'] = categoryList.map((e)=>e.toJson()).toList();
    _data['allFoods'] = allFoods;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class CategoryList {
  CategoryList({
    required this.id,
    required this.ownerId,
    required this.oldId,
    required this.createdAt,
    required this.updatedAt,
    required this.restaurantId,
    required this.name,
    required this.imageid,
    required this.sequence,
    required this.desc,
    required this.visible,
    required this.parent,
    required this.type,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.segregatePrint,
    required this.bgColor,
    required this.isCatering,
  });
  late final int id;
  late final int ownerId;
  late final int oldId;
  late final String createdAt;
  late final String updatedAt;
  late final String restaurantId;
  late final String name;
  late final int imageid;
  late final int sequence;
  late final String desc;
  late final int visible;
  late final int parent;
  late final String type;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final int segregatePrint;
  late final String bgColor;
  late final int isCatering;

  CategoryList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    ownerId = json['owner_id'];
    oldId = json['old_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    restaurantId = json['restaurant_id'];
    name = json['name'];
    imageid = json['imageid'];
    sequence = json['sequence'];
    desc = json['desc'];
    visible = json['visible'];
    parent = json['parent'];
    type = json['type'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    segregatePrint = json['segregate_print'];
    bgColor = json['bg_color'];
    isCatering = json['is_catering'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['owner_id'] = ownerId;
    _data['old_id'] = oldId;
    _data['created_at'] = createdAt;
    _data['updated_at'] = updatedAt;
    _data['restaurant_id'] = restaurantId;
    _data['name'] = name;
    _data['imageid'] = imageid;
    _data['sequence'] = sequence;
    _data['desc'] = desc;
    _data['visible'] = visible;
    _data['parent'] = parent;
    _data['type'] = type;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['segregate_print'] = segregatePrint;
    _data['bg_color'] = bgColor;
    _data['is_catering'] = isCatering;
    return _data;
  }
}

class HalfNHalfData {
  HalfNHalfData({
    required this.id,
    required this.name,
    required this.desc,
    required this.offeredPrice,
    required this.thisPrice,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.variant,
    required this.allFoods,
    required this.foodList,
    required this.allBase,
  });
  late final int id;
  late final String name;
  late final String desc;
  late final double offeredPrice;
  late final int thisPrice;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final String variant;
  late final int allFoods;
  late final List<FoodList> foodList;
  late final List<dynamic> allBase;

  HalfNHalfData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    desc = json['desc'];
    offeredPrice = json['offered_price'];
    thisPrice = json['this_price'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    variant = json['variant'];
    allFoods = json['allFoods'];
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
    allBase = List.castFrom<dynamic, dynamic>(json['all_base']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['desc'] = desc;
    _data['offered_price'] = offeredPrice;
    _data['this_price'] = thisPrice;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['variant'] = variant;
    _data['allFoods'] = allFoods;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    _data['all_base'] = allBase;
    return _data;
  }
}

// class HalfNHalfFoodList {
//   HalfNHalfFoodList({
//     required this.id,
//     required this.name,
//     required this.image_path,
//     required this.price,
//     required this.discountprice,
//     required this.desc,
//     required this.prod_qty,
//     required this.sold_out,
//     required this.ingredients,
//     required this.contains,
//     required this.food_addons,
//     required this.cat_name,
//     required this.type,
//     required this.makemyown,
//     required this.choose_number_items
//   });
//   late final int id;
//   late final String name;
//   late final String image_path;
//   late final int price;
//   late final String discountprice;
//   late final int desc;
//   late final int prod_qty;
//   late final int sold_out;
//   late final String ingredients;
//   late final String contains;
//   late final String food_addons ;
//   late final int cat_name ;
//   late final String type ;
//   late final int makemyown;
//   late final int choose_number_items ;
//
//   HalfNHalfFoodList.fromJson(Map<String, dynamic> json){
//     id = json['id'] ;
//     name = json['name'] ;
//     image_path = json['image_path'];
//     price = json['price'];
//     discountprice = json['discountprice'];
//     desc = json['desc'];
//     prod_qty = json['prod_qty'];
//     sold_out = json['sold_out'];
//     ingredients = json['ingredients'];
//     contains = json['contains'];
//     food_addons = json['food_addons'];
//     cat_name = json['cat_name'];
//     type = json['type'];
//     makemyown= json['makemyown'];
//     choose_number_items= json['choose_number_items'];
//
//
//
//     if(json['food_list_with_details'] != null) {
//       foodListWithDetails = FoodListWithDetails.fromJson(json['food_list_with_details']);
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['id'] = id;
//     _data['name'] = name;
//     _data['image_path'] = image_path;
//     _data['price'] = price;
//     _data['discountprice'] = discountprice;
//     _data['desc'] = desc;
//     _data['discountprice'] = discountprice;
//     _data['prod_qty'] = prod_qty;
//     _data['sold_out'] = sold_out;
//     _data['ingredients'] = ingredients;
//     _data['contains'] = contains;
//     _data['food_addons'] = food_addons;
//     _data['cat_name'] = cat_name;
//     _data['type'] = type;
//     _data['makemyown'] = makemyown;
//     _data['choose_number_items'] = choose_number_items;
//     return _data;
//   }
// }

class DealDataList {
  DealDataList({
    required this.id,
    required this.name,
    required this.amount,
    required this.desc,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.showQrcode,
    required this.dealData,
  });
  late final int id;
  late final String name;
  late final String amount;
  late final String desc;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int showQrcode;
  late final List<DealData> dealData;

  DealDataList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    amount = json['amount'];
    desc = json['desc'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    dealData = List.from(json['deal_data']).map((e)=>DealData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['amount'] = amount;
    _data['desc'] = desc;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['deal_data'] = dealData.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class DealData {
  DealData({
    required this.numberOfItem,
    required this.category,
    required this.variantName,
    required this.foodList,
    required this.defaultProduct,
  });
  late final String numberOfItem;
  late final String category;
  late final String variantName;
  late final List<FoodList> foodList;
  late final String defaultProduct;

  DealData.fromJson(Map<String, dynamic> json){
    numberOfItem = json['number_of_item'];
    category = json['category'];
    variantName = json['variant_name'];
    foodList = List.from(json['food_list']).map((e)=>FoodList.fromJson(e)).toList();
    defaultProduct = json['default_product'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['number_of_item'] = numberOfItem;
    _data['category'] = category;
    _data['variant_name'] = variantName;
    _data['food_list'] = foodList.map((e)=>e.toJson()).toList();
    _data['default_product'] = defaultProduct;
    return _data;
  }
}

class SpecialDealDataList {
  SpecialDealDataList({
    required this.id,
    required this.name,
    required this.amount,
    required this.saveAmount,
    required this.desc,
    required this.showApp,
    required this.showWeb,
    required this.showPos,
    required this.isThisPrice,
    required this.showQrcode,
    required this.dealData,
    required this.options,
    required this.startDate,
    required this.startTime,
    required this.endTime,
    required this.days,
  });
  late final int id;
  late final String name;
  late final String amount;
  late final String saveAmount;
  late final String desc;
  late final int showApp;
  late final int showWeb;
  late final int showPos;
  late final int isThisPrice;
  late final int showQrcode;
  late final List<DealData> dealData;
  late final int options;
  late final String startDate;
  late final String startTime;
  late final String endTime;
  late final String days;

  SpecialDealDataList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    amount = json['amount'];
    saveAmount = json['save_amount'];
    desc = json['desc'];
    showApp = json['show_app'];
    showWeb = json['show_web'];
    showPos = json['show_pos'];
    isThisPrice = json['is_this_price'];
    showQrcode = json['show_qrcode'];
    dealData = List.from(json['deal_data']).map((e)=>DealData.fromJson(e)).toList();
    options = json['options'];
    startDate = json['start_date'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    days = json['days'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['name'] = name;
    _data['amount'] = amount;
    _data['save_amount'] = saveAmount;
    _data['desc'] = desc;
    _data['show_app'] = showApp;
    _data['show_web'] = showWeb;
    _data['show_pos'] = showPos;
    _data['is_this_price'] = isThisPrice;
    _data['show_qrcode'] = showQrcode;
    _data['deal_data'] = dealData.map((e)=>e.toJson()).toList();
    _data['options'] = options;
    _data['start_date'] = startDate;
    _data['start_time'] = startTime;
    _data['end_time'] = endTime;
    _data['days'] = days;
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
    required this.prod_qty,
    required this.price,
    required this.dprice,
  });
  late final int id;
  late final String createdAt;
  late final String updatedAt;
  late final int food;
  late final String name;
  late final String variantType;
  late final int imageid;
  late final int prod_qty;
  late final String price;
  late final String dprice;

  VariantDetail.fromJson(Map<String, dynamic> json){
    id = json['id'];
    createdAt = json['created_at']??'';
    updatedAt = json['updated_at']??'';
    food = json['food'];
    prod_qty = json['prod_qty'];
    name = json['name'];
    variantType = json['variant_type'];
    imageid = json['imageid'];
    price = json['price'];
    dprice = json['dprice'];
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
    return _data;
  }
}

class AddonsDataArray {
  AddonsDataArray({
    this.addonsName,
    this.addonsPrice,
    this.addonsId,
  });
  String? addonsName;
  String ?addonsPrice;
  int? addonsId;

  AddonsDataArray.fromJson(Map<String, dynamic> json){
    addonsName = json['addons_name'];
    addonsPrice = json['addons_price'];
    addonsId = json['addons_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['addons_name'] = addonsName;
    _data['addons_price'] = addonsPrice;
    _data['addons_id'] = addonsId;
    return _data;
  }
}