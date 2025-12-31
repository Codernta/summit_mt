import 'dart:convert';

class UserDataModel {
  int id;
  String name;
  String username;


  UserDataModel({
    required this.id,
    required this.name,
    required this.username,

  });


  factory UserDataModel.fromJson(Map<String,dynamic>json){
    return UserDataModel(id: json['id'], name: json['name'], username: json['email']);
  }

}

// class Address {
//   String street;
//   String suite;
//   String city;
//   String zipcode;
//   Geo geo;
//
//   Address({
//     required this.street,
//     required this.suite,
//     required this.city,
//     required this.zipcode,
//     required this.geo,
//   });
//
// }
//
// class Geo {
//   String lat;
//   String lng;
//
//   Geo({
//     required this.lat,
//     required this.lng,
//   });
//
// }
//
// class Company {
//   String name;
//   String catchPhrase;
//   String bs;
//
//   Company({
//     required this.name,
//     required this.catchPhrase,
//     required this.bs,
//   });
//
// }
