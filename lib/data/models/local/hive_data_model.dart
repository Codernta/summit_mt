

import 'package:hive/hive.dart';

part 'hive_data_model.g.dart';

@HiveType(typeId:0)
class UserModel extends HiveObject{

  @HiveField(0)
  String? name;

  @HiveField(1)
  String? emailId;

  UserModel({
    required this.name,
    required this.emailId
});
}