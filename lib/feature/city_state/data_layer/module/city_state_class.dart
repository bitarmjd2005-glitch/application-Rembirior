class City {
  String name;
  String id;
  String idState;
  City({required this.name, required this.id,required this.idState});
  factory City.fromjson(Map<String, dynamic> json) {
    return City(name: json['name'], id: json['id'].toString(),idState: json['state_id'].toString());
  }
  static List<City> fromjsonlist(List json) {
    List<City> list = [];
    json.forEach((e) => list.add(City.fromjson(e)));
    return list;
  }
}

class State {
  String name;
  String id;
  State({required this.name, required this.id});
  factory State.fromjson(Map<String, dynamic> json) {
    return State(name: json['name'], id: json['id'].toString());
  }
  static List<State> fromjsonlist(List json) {
    List<State> list = [];
    json.forEach((e) => list.add(State.fromjson(e)));
    return list;
  }
}
