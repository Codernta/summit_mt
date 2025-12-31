


import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:summit_mt/data/models/remote/user_data_model.dart';

class UserRepository {
  Future<List<UserDataModel>> fetchUserData() async{
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/users")
    );

    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e)=> UserDataModel.fromJson(e)).toList();
    }else{
      throw Exception('Failed to fetch user data');
    }
  }
}