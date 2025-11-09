import 'dart:convert';
import 'package:bloc_network_example/user.dart';
import 'package:http/http.dart' as http;



class UserApiProvider {
Future <List <User>> getUser() async{
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body) as List<dynamic>;
    return jsonList.map((jsonItem) => User.fromJson(jsonItem as Map<String, dynamic>)).toList();
  } else {
    throw Exception('Failed to load users: ${response.statusCode}');
  }
}



}
