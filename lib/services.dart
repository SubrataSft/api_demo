import 'package:http/http.dart' as http;

import 'model.dart';

class ApiServices{

  Future<List<User>?> getModel()async{
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
    if(response.statusCode == 200){
      final json = response.body;
      return userFromJson(json);
    }
    return null;
  }

}