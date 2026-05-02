import 'dart:convert';


import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:store/Screens/search/searche_controller.dart';
import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http;
import 'package:store/models/search_model.dart';
class SearchService{

//String K =ServerConfig.search+SearchController().search.toString();
  //var message;




  Future<List<Datum>>onClickSearch(String token,String search)async{
    var url = Uri.parse(ServerConfig.domainNameServer + ServerConfig.search+search);
    var response = await http.get(url,
        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
print(response.body);

    if(response.statusCode==200){

      var searchResult = await welcomeFromJson(response.body);

      return searchResult.data;

      // if(searchResult.data.categoryResults != [null]){
      //   return searchResult.data.categoryResults;
      // }
      // else if(searchResult.data.nameResults != [null]){
      //   return searchResult.data.nameResults;
      // }
      // else if(searchResult.data.expirationResults != [null]){
      //   return searchResult.data.expirationResults;
      // }
      // else {
      //
      //   return [];
      // }

    }
    else {
      return [];
    }
  }
}
