import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:summit_mt/Presentation/bloc/user_event.dart';
import 'package:summit_mt/Presentation/bloc/user_state.dart';
import 'package:summit_mt/repositories/hive_repository.dart';
import 'package:summit_mt/repositories/user_repository.dart';



class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;
  final HiveUserRepo hiveUserRepo;

UserBloc(this.userRepository, this.hiveUserRepo) : super(UserInitial()){

  on<FetchUsers>((event,emit) async{
    emit(UserLoading());

    try{

      final users = await userRepository.fetchUserData();
      final user = await hiveUserRepo.getUsers();
emit(UserLoaded(users,user));
 }catch(e){
      emit(UserError(e.toString()));
    }
});

  on<AddUser>((event,emit)async{
    final users = await userRepository.fetchUserData();
    await hiveUserRepo.addUser(event.user);
    emit(UserLoaded(users, hiveUserRepo.getUsers()));
  });

  on<UpdateUser>((event,emit)async{
    final users = await userRepository.fetchUserData();
    await hiveUserRepo.updateUser(event.index, event.user);
    emit(UserLoaded(users, hiveUserRepo.getUsers()));
  });

  on<DeleteUser>((event,emit)async{
    final users = await userRepository.fetchUserData();
    await hiveUserRepo.deleteUser(event.index,);
    emit(UserLoaded(users, hiveUserRepo.getUsers()));
  });
}
}