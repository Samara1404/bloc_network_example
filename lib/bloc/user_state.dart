
abstract class UserState {
  get errorMessage => null;

  get loadedUsers => null;
}

class UserEmptyState extends UserState {}
class UserLoadingState extends UserState {}
class UserLoadState extends UserState {

  List<dynamic> loadedUser;
  UserLoadState({required this.loadedUser});
}

class UserErrorstate extends UserState{

}