import 'dart:convert';

import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http;
import 'package:store/config/user_information.dart';
import 'package:store/models/product_details.dart';

class ProductsDetailsService{


  var message;

 // var url = Uri.parse(ServerConfig.domainNameServer + ServerConfig.product_details);

  // Future<List<Datum>>getProductInfo(String token,id)async{
  // print(url);
  //   var response = await http.post(url,
  //       headers: {
  //         'Accept': 'application/json',
  //         'Authorization':'Bearer '+token,
  //       },
  //       body: {
  //     'product_id':10,
  //       }
  //
  //   );
  //   print(response.statusCode);
  //   print(response.body);
  //
  //
  //     var productsInfo = welcomeFromJson(response.body);
  //     return productsInfo.data;
  //
  // }
  // Future<List<UserDatum>>getUserInfo(String token,id)async{
  //   var url2 = Uri.parse(ServerConfig.domainNameServer + ServerConfig.getProducts+id);
  //   var response = await http.get(url2,
  //       headers: {
  //         'Accept': 'application/json',
  //         'Authorization':'Bearer '+token,
  //       }
  //
  //   );
  //   print(response.statusCode);
  //   print(response.body);
  //
  //   if(response.statusCode==200){
  //
  //     var userInfo = welcomeFromJson(response.body);
  //     return userInfo.userData;
  //   }else {
  //     return [];
  //   }
  // }
  Future<bool>removeLike(String token)async{
    var url3=Uri.parse(ServerConfig.domainNameServer+ServerConfig.remove_like+UserInformation.Product_id);
    var response=await http.post(url3,

        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
      //message=jsonResponse['message'];
      return true;
    }
    else{
      var jsonResponse = jsonDecode(response.body);
     // message=jsonResponse['message'];
      return false;
    }
  }
  Future<bool>addLike(String token)async{
    var url3=Uri.parse(ServerConfig.domainNameServer+ServerConfig.add_like+UserInformation.Product_id);
    var response=await http.post(url3,

        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
     // message=jsonResponse['message'];
      return true;
    }
    else{
      var jsonResponse = jsonDecode(response.body);
      //message=jsonResponse['message'];
      return false;
    }
  }

}
