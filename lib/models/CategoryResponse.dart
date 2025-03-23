import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : [{"name":"Food","categories":[{"id":"e5351b28-3a04-4ddb-f3c6-08dac6d81d78","icon":"https://api.ozzymart.com.au/uploads/categoryImage/ojorvthhvwv.png","title":"Drinks","childCategories":[{"id":"0b154ccd-444f-437b-f3d0-08dac6d81d78","icon":"https://api.ozzymart.com.au/uploads/categoryImage/m2tgbuc0wbl.png","title":"Soft Drinks"},{"id":"5926fb21-488a-4513-ebbe-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/tg1oksds1qr.png","title":"Water"},{"id":"bbc0cc73-c4fe-4a8c-ebef-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/yyfce0q5foy.png","title":"Milk","childCategories":[{"id":"bf28e2b9-dbe6-46fc-ec23-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/g4bfouoz1zq.png","title":"Organic"}]}]},{"id":"0c1e531d-2783-4707-43a9-08dacba0bbfd","icon":"https://api.ozzymart.com.au/uploads/categoryImage/2hqvr35s1oi.png","title":"Fruits","childCategories":[{"id":"00070c37-ffa4-4a05-43b9-08dacba0bbfd","icon":"https://api.ozzymart.com.au/uploads/categoryImage/lzsb0j2klyb.png","title":"Orange"},{"id":"725da92c-f9e7-4c90-8265-08dacba929ee","icon":"https://api.ozzymart.com.au/uploads/categoryImage/vedvirr34pk.png","title":"Bergamot orange"}]},{"id":"181c5a7b-fb70-40d5-ce8f-08dae6f9cdfa","icon":"https://api.ozzymart.com.au/uploads/categoryImage/rokhm0nvlfe.png","title":"Pantry","childCategories":[{"id":"0079581b-a79c-48ca-ceb8-08dae6f9cdfa","icon":"https://api.ozzymart.com.au/uploads/categoryImage/n1slficy42m.png","title":"Food"}]},{"id":"311c11f2-388d-4771-8fbd-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/u4klsslfjhe.png","title":"Lunch Box"},{"id":"ceb995a7-50c8-4629-8fd9-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/4ksnn3yla1e.png","title":"Snacks"},{"id":"cb0ccd30-5e58-4e32-8ffc-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/gfungttn5nb.png","title":"Baby"},{"id":"4d36f6cb-ebc0-4fbe-11d0-08dae8cf4f89","icon":"https://api.ozzymart.com.au/uploads/categoryImage/r5zm4c1rmw4.png","title":"Breakfast"},{"id":"4916b7b0-f105-44b0-2fc4-08dae8d78b7a","icon":"https://api.ozzymart.com.au/uploads/categoryImage/1bjuacgt35f.png","title":"Catering Service","childCategories":[{"id":"c3e6ee45-f74f-450c-2ed1-08dae8d78b7a","icon":"https://api.ozzymart.com.au/uploads/categoryImage/mfpx5plbxjy.png","title":"Dinner"}]}]},{"name":"Health & Beauty","categories":[{"id":"4d8e2bf8-99fc-4b58-902e-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/gz0j0oj4m3n.png","title":"Health & Beauty"}]}]
/// errors : [""]

CategoryResponse categoryResponseFromJson(String str) => CategoryResponse.fromJson(json.decode(str));
String categoryResponseToJson(CategoryResponse data) => json.encode(data.toJson());
class CategoryResponse {
  CategoryResponse({
      bool? isSuccess, 
      num? statusCode, 
      List<CategoryItem>? data,
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  CategoryResponse.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CategoryItem.fromJson(v));
      });
    }
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  List<CategoryItem>? _data;
  List<String>? _errors;
CategoryResponse copyWith({  bool? isSuccess,
  num? statusCode,
  List<CategoryItem>? data,
  List<String>? errors,
}) => CategoryResponse(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<CategoryItem>? get data => _data;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['errors'] = _errors;
    return map;
  }

}

/// name : "Food"
/// categories : [{"id":"e5351b28-3a04-4ddb-f3c6-08dac6d81d78","icon":"https://api.ozzymart.com.au/uploads/categoryImage/ojorvthhvwv.png","title":"Drinks","childCategories":[{"id":"0b154ccd-444f-437b-f3d0-08dac6d81d78","icon":"https://api.ozzymart.com.au/uploads/categoryImage/m2tgbuc0wbl.png","title":"Soft Drinks"},{"id":"5926fb21-488a-4513-ebbe-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/tg1oksds1qr.png","title":"Water"},{"id":"bbc0cc73-c4fe-4a8c-ebef-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/yyfce0q5foy.png","title":"Milk","childCategories":[{"id":"bf28e2b9-dbe6-46fc-ec23-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/g4bfouoz1zq.png","title":"Organic"}]}]},{"id":"0c1e531d-2783-4707-43a9-08dacba0bbfd","icon":"https://api.ozzymart.com.au/uploads/categoryImage/2hqvr35s1oi.png","title":"Fruits","childCategories":[{"id":"00070c37-ffa4-4a05-43b9-08dacba0bbfd","icon":"https://api.ozzymart.com.au/uploads/categoryImage/lzsb0j2klyb.png","title":"Orange"},{"id":"725da92c-f9e7-4c90-8265-08dacba929ee","icon":"https://api.ozzymart.com.au/uploads/categoryImage/vedvirr34pk.png","title":"Bergamot orange"}]},{"id":"181c5a7b-fb70-40d5-ce8f-08dae6f9cdfa","icon":"https://api.ozzymart.com.au/uploads/categoryImage/rokhm0nvlfe.png","title":"Pantry","childCategories":[{"id":"0079581b-a79c-48ca-ceb8-08dae6f9cdfa","icon":"https://api.ozzymart.com.au/uploads/categoryImage/n1slficy42m.png","title":"Food"}]},{"id":"311c11f2-388d-4771-8fbd-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/u4klsslfjhe.png","title":"Lunch Box"},{"id":"ceb995a7-50c8-4629-8fd9-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/4ksnn3yla1e.png","title":"Snacks"},{"id":"cb0ccd30-5e58-4e32-8ffc-08dae8c8af2d","icon":"https://api.ozzymart.com.au/uploads/categoryImage/gfungttn5nb.png","title":"Baby"},{"id":"4d36f6cb-ebc0-4fbe-11d0-08dae8cf4f89","icon":"https://api.ozzymart.com.au/uploads/categoryImage/r5zm4c1rmw4.png","title":"Breakfast"},{"id":"4916b7b0-f105-44b0-2fc4-08dae8d78b7a","icon":"https://api.ozzymart.com.au/uploads/categoryImage/1bjuacgt35f.png","title":"Catering Service","childCategories":[{"id":"c3e6ee45-f74f-450c-2ed1-08dae8d78b7a","icon":"https://api.ozzymart.com.au/uploads/categoryImage/mfpx5plbxjy.png","title":"Dinner"}]}]

CategoryItem dataFromJson(String str) => CategoryItem.fromJson(json.decode(str));
String dataToJson(CategoryItem data) => json.encode(data.toJson());
class CategoryItem {
  CategoryItem({
      String? name, 
      List<Categories>? categories,}){
    _name = name;
    _categories = categories;
}

  CategoryItem.fromJson(dynamic json) {
    _name = json['name'];
    if (json['categories'] != null) {
      _categories = [];
      json['categories'].forEach((v) {
        _categories?.add(Categories.fromJson(v));
      });
    }
  }
  String? _name;
  List<Categories>? _categories;
  CategoryItem copyWith({  String? name,
  List<Categories>? categories,
}) => CategoryItem(  name: name ?? _name,
  categories: categories ?? _categories,
);
  String? get name => _name;
  List<Categories>? get categories => _categories;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    if (_categories != null) {
      map['categories'] = _categories?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "e5351b28-3a04-4ddb-f3c6-08dac6d81d78"
/// icon : "https://api.ozzymart.com.au/uploads/categoryImage/ojorvthhvwv.png"
/// title : "Drinks"
/// childCategories : [{"id":"0b154ccd-444f-437b-f3d0-08dac6d81d78","icon":"https://api.ozzymart.com.au/uploads/categoryImage/m2tgbuc0wbl.png","title":"Soft Drinks"},{"id":"5926fb21-488a-4513-ebbe-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/tg1oksds1qr.png","title":"Water"},{"id":"bbc0cc73-c4fe-4a8c-ebef-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/yyfce0q5foy.png","title":"Milk","childCategories":[{"id":"bf28e2b9-dbe6-46fc-ec23-08daf92d18b9","icon":"https://api.ozzymart.com.au/uploads/categoryImage/g4bfouoz1zq.png","title":"Organic"}]}]

Categories categoriesFromJson(String str) => Categories.fromJson(json.decode(str));
String categoriesToJson(Categories data) => json.encode(data.toJson());
class Categories {
  Categories({
      String? id, 
      String? icon, 
      String? title, 
      List<ChildCategories>? childCategories,}){
    _id = id;
    _icon = icon;
    _title = title;
    _childCategories = childCategories;
}

  Categories.fromJson(dynamic json) {
    _id = json['id'];
    _icon = json['icon'];
    _title = json['title'];
    if (json['childCategories'] != null) {
      _childCategories = [];
      json['childCategories'].forEach((v) {
        _childCategories?.add(ChildCategories.fromJson(v));
      });
    }
  }
  String? _id;
  String? _icon;
  String? _title;
  List<ChildCategories>? _childCategories;
Categories copyWith({  String? id,
  String? icon,
  String? title,
  List<ChildCategories>? childCategories,
}) => Categories(  id: id ?? _id,
  icon: icon ?? _icon,
  title: title ?? _title,
  childCategories: childCategories ?? _childCategories,
);
  String? get id => _id;
  String? get icon => _icon;
  String? get title => _title;
  List<ChildCategories>? get childCategories => _childCategories;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['icon'] = _icon;
    map['title'] = _title;
    if (_childCategories != null) {
      map['childCategories'] = _childCategories?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "0b154ccd-444f-437b-f3d0-08dac6d81d78"
/// icon : "https://api.ozzymart.com.au/uploads/categoryImage/m2tgbuc0wbl.png"
/// title : "Soft Drinks"

ChildCategories childCategoriesFromJson(String str) => ChildCategories.fromJson(json.decode(str));
String childCategoriesToJson(ChildCategories data) => json.encode(data.toJson());
class ChildCategories {
  ChildCategories({
      String? id, 
      String? icon, 
      String? title,}){
    _id = id;
    _icon = icon;
    _title = title;
}

  ChildCategories.fromJson(dynamic json) {
    _id = json['id'];
    _icon = json['icon'];
    _title = json['title'];
  }
  String? _id;
  String? _icon;
  String? _title;
ChildCategories copyWith({  String? id,
  String? icon,
  String? title,
}) => ChildCategories(  id: id ?? _id,
  icon: icon ?? _icon,
  title: title ?? _title,
);
  String? get id => _id;
  String? get icon => _icon;
  String? get title => _title;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['icon'] = _icon;
    map['title'] = _title;
    return map;
  }

}