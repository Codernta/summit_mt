import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:summit_mt/Presentation/Pages/home_screen.dart';
import 'package:summit_mt/Presentation/bloc/user_bloc.dart';
import 'package:summit_mt/Presentation/bloc/user_event.dart';
import 'package:summit_mt/data/models/local/hive_data_model.dart';
import 'package:summit_mt/repositories/hive_repository.dart';

import 'repositories/user_repository.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>('users');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(create:  (_)=> UserBloc(
          UserRepository(),HiveUserRepo())..add(FetchUsers(),),
    child: HomeScreen(),
    ),
    );
  }
}

