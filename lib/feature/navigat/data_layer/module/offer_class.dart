import 'dart:convert';

import 'package:final_project_tamkeen/core/rout.dart';

class OfferClass {
  final String providerName;
  final String image;

  OfferClass({required this.providerName, required this.image});

  factory OfferClass.fromjson(Map<String, dynamic> json) {
    return OfferClass(
      providerName: json['serviceProvider']['provider_name'],
      image: json['media']['image'][0]['original_url'],
    );
  }
//يلي جايينا من الداتا :
// jsonlist 
// فكل عنصر مناخده ومنضيفه لل ليست تبعنا يلي  انشئناها هون 
//  
  static List<OfferClass> fromJsonList(List jsonlist) {
    List<OfferClass> list = [];

    jsonlist.forEach((e) {
      list.add(OfferClass.fromjson(e));
    });
    return list;
  }
  
}
