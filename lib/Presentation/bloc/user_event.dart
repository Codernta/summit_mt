

import 'package:summit_mt/data/models/local/hive_data_model.dart';

abstract class UserEvent{}

class FetchUsers extends UserEvent{}

class AddUser extends UserEvent{
  late final UserModel user;
  AddUser(this.user);

}

class UpdateUser extends UserEvent{
  late final int index;
  late final UserModel user;
  UpdateUser(this.index,this.user);
}

class DeleteUser extends UserEvent{
  late final int index;
  DeleteUser(this.index);
}
