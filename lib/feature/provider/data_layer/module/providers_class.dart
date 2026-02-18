class ProvidersClass {
  String id;
  String provider_name;
  String shop_name;
  String description;
  String? address;
  String views;
  String status;
  String subcat_name;
  String subcat_description;
  String image;
  List<tags> name_tage;
  List<tags> id_tage;
  ProvidersClass({
    required this.id,
    required this.provider_name,
    required this.shop_name,
    required this.description,
    this.address,
    required this.views,
    required this.status,
    required this.subcat_name,
    required this.subcat_description,
    required this.image,
    required this.name_tage,
    required this.id_tage,
  });
  factory ProvidersClass.fromjson(Map<String, dynamic> json) {
    return ProvidersClass(
      id: json['id'].toString(),
      provider_name: json['provider_name'],
      shop_name: json['shop_name'],
      description: json['description'],
      address: json['address'],
      views: json['views'].toString(),
      status: json['status'].toString(),
      subcat_name: json['subCategory']['name'],
      subcat_description: json['subCategory']['description'],
      image: json['media']['image'][0]['original_url'],
      id_tage: json['tags'] != null ? tags.fromjsonlist(json['tags']) : [],
      name_tage: json['tags'] != null ? tags.fromjsonlist(json['tags']) : [],
    );
  }
  static List<ProvidersClass> fromjsonlist(List json) {
    List<ProvidersClass> list = [];
    json.forEach((e) => list.add(ProvidersClass.fromjson(e)));
    return list;
  }
}

class tags {
  String id;
  String name;
  tags({required this.id, required this.name});
  factory tags.fromjson(Map<String, dynamic> json) {
    return tags(id: json['id'].toString(), name: json['name']);
  }
  static List<tags> fromjsonlist(List json) {
    List<tags> list = [];
    json.forEach((e) => list.add(tags.fromjson(e)));
    return list;
  }
}
