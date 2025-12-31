

import 'package:hive/hive.dart';
import 'package:summit_mt/data/models/local/hive_data_model.dart';

class HiveUserRepo{

  final Box<UserModel> box = Hive.box<UserModel>('users');
  List<UserModel>  getUsers() => box.values.toList();

  Future<void> addUser(UserModel user) async{
    await box.add(user);
  }

  Future<void> updateUser(int index, UserModel user) async{
    await box.putAt(index, user);
  }

  Future<void> deleteUser(int index) async{
    await box.deleteAt(index);
  }
}