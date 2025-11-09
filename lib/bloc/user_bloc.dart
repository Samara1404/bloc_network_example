import 'package:bloc_network_example/bloc/user_event.dart';
import 'package:bloc_network_example/bloc/user_state.dart';
import 'package:bloc_network_example/services/user_repository.dart';
import 'package:bloc_network_example/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
   final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(UserEmptyState());

  getInitialState() => throw UnimplementedError();

  Stream <UserState>mapEventToState(UserEvent)  async*{
    if (UserEvent is UserLoadEvent){
      yield UserLoadingState();
      try {
        final List<User> _loadedUserList =await userRepository.getUsers();
        yield UserLoadState(loadedUser: _loadedUserList);
      } catch (_){
        yield UserErrorstate();
      }
    }
  }
}