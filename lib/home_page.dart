import 'package:bloc_network_example/bloc/user_bloc.dart';
import 'package:bloc_network_example/services/user_repository.dart';
import 'package:bloc_network_example/widgets/user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/action_buttons.dart';

class HomePage extends StatelessWidget {
  final UserRepository userRepository = UserRepository();
   HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserBloc> (
      create: (context) => UserBloc(userRepository: UserRepository()),
      child:    Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Users list'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          ActionButtons(),
          Expanded(child: UserList()),
        ],
      ),
    ),
    );
 
  }
}