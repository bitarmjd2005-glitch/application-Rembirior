class GovernmentClass {
  String name;
  String svg_image;
  List<social> socialName;
  List<social> socialLink;
  GovernmentClass({
    required this.name,
    required this.svg_image,
    required this.socialName,
    required this.socialLink,
  });
 factory GovernmentClass.fromjson(Map<String, dynamic> json) {
  return GovernmentClass(
    name: json['name'] ?? '',
    svg_image: json['svg_image'] ?? '',
    socialName: json['socialLinks'] != null
        ? social.fromjsonlist(json['socialLinks'])
        : [],
    socialLink: json['sociallinks'] != null
        ? social.fromjsonlist(json['sociallinks'])
        : [],
  );
}

  static List<GovernmentClass> fromjsonlist(List json) {
    List<GovernmentClass> list = [];
    json.forEach((e) => list.add(GovernmentClass.fromjson(e)));
    return list;
  }
}

class social {
  String id;
  String name;
  String link;
  social({required this.id, required this.name, required this.link});
  factory social.fromjson(Map<String, dynamic> json) {
    return social(
      id: json['id'].toString(),
      name: json['type_label'],
      link: json['value'],
    );
  }
  static List<social> fromjsonlist(List json) {
    List<social> list = [];
    json.forEach((e) => list.add(social.fromjson(e)));
    return list;
  }
}
