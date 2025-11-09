
import 'package:bloc_network_example/services/user_api_provider.dart';
import 'package:bloc_network_example/user.dart';

class UserRepository {
  final UserApiProvider _usersProvider = UserApiProvider();
  Future<List<User>> getUsers() => _usersProvider.getUser();
}