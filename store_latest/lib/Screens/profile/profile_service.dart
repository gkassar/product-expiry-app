import 'dart:convert';

import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http;
import 'package:store/config/user_information.dart';
import 'package:store/models/user_info-model.dart';
import 'package:store/models/user.dart';
import 'package:store/storage/secure_storage.dart';
import 'package:store/models/my_products.dart';

class ProfileService {
  var message;
  var token;
  var url = Uri.parse(ServerConfig.domainNameServer + ServerConfig.logout);
 var url2=Uri.parse(ServerConfig.domainNameServer+ServerConfig.delete);
 var url3=Uri.parse(ServerConfig.domainNameServer+ServerConfig.user_info);
 var url4 = Uri.parse(ServerConfig.domainNameServer+ServerConfig.user_products);
  Future<bool> logout(String token) async {
    var response = await http.post(url, headers: {
      'Accept': 'application/json',
      'Authorization':'Bearer '+token,
    }, );
    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];

      return true;
    } else if (response.statusCode == 422) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];
      return false;
    } else if (response.statusCode == 401) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];
      return false;
    } else {
      message = 'server error';
      return false;
    }
  }
  Future<bool> delete(String token) async {
    var response = await http.delete(url2, headers: {
      'Accept': 'application/json',
      'Authorization':'Bearer '+token,
    }, );
    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];

      return true;
    } else if (response.statusCode == 422) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];
      return false;
    } else if (response.statusCode == 401) {
      var jsonResponse = jsonDecode(response.body);
      message = jsonResponse['message'];
      return false;
    } else {
      message = 'server error';
      return false;
    }
  }
  Future<List<Datum>>getUserInfo(String token)async{
    var response = await http.get(url3,
        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
    print(response.statusCode);
    print(response.body);

    if(response.statusCode==200){

      var userInfo = welcomeFromJson(response.body);
      return userInfo.data;
    }else {
      return [];
    }
  }
  Future<List<Datum2>>getProducts(String token)async{
    var response = await http.get(url4,
        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
    print(response.statusCode);
    print(response.body);

    if(response.statusCode==200){

      var products = welcomeFromJson2(response.body);
      return products.data;
    }else {
      return [];
    }
  }
}
