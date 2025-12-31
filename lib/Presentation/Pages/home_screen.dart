

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:summit_mt/Presentation/Pages/local_data_screen.dart';
import 'package:summit_mt/Presentation/bloc/user_bloc.dart';
import 'package:summit_mt/Presentation/bloc/user_event.dart';
import 'package:summit_mt/Presentation/bloc/user_state.dart';
import 'package:summit_mt/data/models/local/hive_data_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {

    return  DefaultTabController(
      initialIndex: 1,
      length: 2,
      child: Scaffold(
          appBar: AppBar(
            title: TabBar( tabs: [
Tab(text: 'User List',),
Tab(text: 'Crud Operations',),
            ],),
          ),
        body: TabBarView(
          children: [
            JsonDataListScreen(),
            CrudOperationScreen()
          ],

        ),
      ),
    );
  }
}

class JsonDataListScreen extends StatelessWidget {
  const JsonDataListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return   BlocBuilder<UserBloc, UserState>(
        builder: (context,state) {
          if(state is UserLoading){
            return const Center(child: CircularProgressIndicator(),);
          }
          if(state is UserLoaded){
            return Container(
              padding: EdgeInsets.all(10),
              height: h,
              width: w,
              child: ListView.separated(
                itemCount:  state.users.length,
                itemBuilder: (context,index){
                  final user = state.users[index];
                  return ListTile(
                    title: Text(user.name),
                    trailing: Text(user.id.toString()),
                  );
                }, separatorBuilder: (BuildContext context, int index) => Divider(),),
            );}
          if (state is UserError){
            return Center(child: Text(state.message),);
          }
          return const SizedBox(height: 50,);
        }
    );
  }
}

class CrudOperationScreen extends StatefulWidget {
  const CrudOperationScreen({super.key});

  @override
  State<CrudOperationScreen> createState() => _CrudOperationScreenState();
}

class _CrudOperationScreenState extends State<CrudOperationScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return   BlocBuilder<UserBloc, UserState>(
        builder: (context,state) {
          if(state is UserLoading){
            return const Center(child: CircularProgressIndicator(),);
          }
          if(state is UserLoaded){
            return Container(
              padding: EdgeInsets.all(10),
              height: h,
              width: w,
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount:  state.user.length,
                      itemBuilder: (context,index){
                        final user = state.user[index];
                        return ListTile(
                          title: Text(user.name ?? ''),
                          trailing:  Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(icon: Icon(Icons.edit),
                                onPressed: ()=> _showForm(context),),

                              IconButton(icon: Icon(Icons.delete),
                                onPressed: ()=> context.read<UserBloc>().add(DeleteUser(index)),)
                            ],
                          ),
                        );
                      },),
                  ),
                  ElevatedButton(onPressed: ()=> _showForm(context), child: Icon(Icons.add))
                ],
              ),
            );}

          return const SizedBox(height: 50,);
        }
    );
  }

  void _showForm(BuildContext context,{UserModel? user, int? index}){
    if(user != null){
      nameController.text = user.name ?? '';
      emailController.text = user.emailId ?? '';
    }else {
      nameController.clear();
      emailController.clear();
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(user == null ? "Add User" : "Edit user"),
          content: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                    hintText: 'Name'
                ),
                controller: nameController,
              ),TextField(
                decoration: InputDecoration(
                    hintText: 'Email'
                ),
                controller: emailController,
              )
            ],
          ),
          actions: [
            TextButton(onPressed: ()=> Navigator.pop(context), child: Text("cancel")),
            TextButton(
              child: Text("Save"),
              onPressed: () {
                final newUser = UserModel(
                    name: nameController.text,
                    emailId: emailController.text
                );

                if(user == null ){
                  context.read<UserBloc>().add(AddUser(newUser));
                }else{
                  context.read<UserBloc>().add(UpdateUser(index!, newUser));
                }
              },
            ),

          ],
        );
      },
    );

  }
}



