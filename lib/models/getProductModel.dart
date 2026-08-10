
class GetProductModel {
  GetProductModel({
    required this.error,
    required this.message,
    required this.data,
  });
  late final String error;
  late final String message;
  late final List<GetProductData> data;

  GetProductModel.fromJson(Map<String, dynamic> json){
    error = json['error'];
    message = json['message'];
    data = List.from(json['data']).map((e)=>GetProductData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['error'] = error;
    _data['message'] = message;
    _data['data'] = data.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class GetProductData {
  GetProductData({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.discountprice,
    required this.desc,
    required this.soldOut,
    required this.showApp,
    required this.showPos,
    required this.showQrcode,
    required this.makemyown,
    required this.chooseNumberItems,
  });
  late final int id;
  late final String name;
  late final String imagePath;
  late final String price;
  late final String discountprice;
  late final String desc;
  late final int soldOut;
  late final int showApp;
  late final int showPos;
  late final int showQrcode;
  late final int makemyown;
  late final int chooseNumberItems;

  GetProductData.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    imagePath = json['image_path'];
    price = json['price'];
    discountprice = json['discountprice'];
    desc = json['desc'];
    soldOut = json['sold_out'];
    showApp = json['show_app'];
    showPos = json['show_pos'];
    showQrcode = json['show_qrcode'];
    makemyown = json['makemyown'];
    chooseNumberItems = json['choose_number_items'];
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
    _data['show_app'] = showApp;
    _data['show_pos'] = showPos;
    _data['show_qrcode'] = showQrcode;
    _data['makemyown'] = makemyown;
    _data['choose_number_items'] = chooseNumberItems;
    return _data;
  }
}