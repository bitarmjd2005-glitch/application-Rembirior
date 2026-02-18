import 'dart:convert';

class SliderModel {
  final int id;
  final String image;

  SliderModel({required this.id, required this.image});

  factory SliderModel.fromJson(Map<String, dynamic> jsonData) {
    return SliderModel(id: jsonData['id'], image: jsonData['image']);
  }
  

   static List<SliderModel> fromJsonList(List jsonList) {
    List<SliderModel> listSlider = [];

    jsonList.forEach((e) {
      listSlider.add(SliderModel.fromJson(e));
    });

    return listSlider;
  }


}
