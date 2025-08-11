import 'dart:convert';

import 'package:api_integration_app/model/jsonmodel.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  final String url = "https://dummyjson.com/products";
  Future<List<Product>> fetchproducts() async {
    final response = await http.get(Uri.parse(url));print("Status code: ${response.statusCode}");
  if(response.statusCode==200){
    
    final data=json.decode(response.body);
    List productjson=data['products'];
    
    return productjson.map((json)=>Product.fromJson(json)).toList();
    
  }else{
    throw Exception( "failed to load");
    
  }
  }
}
