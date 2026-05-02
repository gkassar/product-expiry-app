import 'dart:convert';

import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http;
import 'package:store/models/products_model.dart';
class ProductsService{


  var message;
  var url = Uri.parse(ServerConfig.domainNameServer + ServerConfig.getProducts);


  Future<List<Datum>>getProducts(String token)async{
var response = await http.get(url,
headers: {
  'Accept': 'application/json',
  'Authorization':'Bearer '+token,
}

);
print(response.statusCode);
print(response.body);

if(response.statusCode==200){

  var products = welcomeFromJson(response.body);
  return products.data;
}else {
  return [];
}
  }
}
