class ProfileClass {
  String first_name ;
  String last_name;
  String phone;
  String image;
  String city;
  String state;
  ProfileClass({
    required this.first_name,
    required this.last_name,
    required this.phone,
    required this.image,
    required this.city,
    required this.state,
  });
  factory ProfileClass.fromjson(Map<String, dynamic> json) {
    return ProfileClass(
      first_name: json['first_name']??'',
      last_name: json['last_name']??'',
      phone: json['phone']??'',
      image: json['image']??'',
      city: json['city']['name']??'',
      state: json['city']['state']['name']??'',

    );
  }
}
