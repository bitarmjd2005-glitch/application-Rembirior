import 'package:final_project_tamkeen/core/rout.dart';

class CategoryClass {
  String id;
  String name;
  String image;
  CategoryClass({required this.id, required this.name, required this.image});
  factory CategoryClass.fromjson(Map<String, dynamic> json) {
    return CategoryClass(
      id: json['id'].toString(),
      name: json['name'],
      image: json['svg_image'],
    );
  }
  static List<CategoryClass> fromJsonList(List json) {
    List<CategoryClass> list = [];
    json.forEach((e) => list.add(CategoryClass.fromjson(e)));
    return list;
  }
}

class SubCategoryClass {
  String id;
  String name;
  String image;
  String nameCategory;
  SubCategoryClass({
    required this.id,
    required this.name,
    required this.image,
    required this.nameCategory,
  });
  factory SubCategoryClass.fromjson(Map<String, dynamic> json) {
    return SubCategoryClass(
      id: json['id'].toString(),
      name: json['name'],
      image: json['svg_image'],
      nameCategory: json['description'],
    );
  }
  static List<SubCategoryClass> fromJsonList(List json) {
    List<SubCategoryClass> list = [];
    json.forEach((e) => list.add(SubCategoryClass.fromjson(e)));
    return list;
  }
}
