import 'package:summit_mt/data/models/local/hive_data_model.dart';
import 'package:summit_mt/data/models/remote/user_data_model.dart';

abstract class UserState{}

   class UserInitial extends UserState{}

  class UserLoading extends UserState{}

class  UserLoaded extends UserState{
  late final List<UserDataModel> users;
  late final List<UserModel> user;
  UserLoaded(this.users,this.user);
}

  class UserError extends UserState{
  final String message;
  UserError(this.message);
  }
