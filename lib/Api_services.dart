import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Api_model.dart';

class Apiservices{
  Future<List<ApiCrud>> fetchApi() async{
    try {
      final url = Uri.parse("https://crud-backend-6t6r.onrender.com/api/get");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final data = body as List;
        return data.map((e) => ApiCrud.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load API data: ${response.statusCode}");
      }
    } catch (e) {
      print("API error: $e");
      return [];
    }
  }
}