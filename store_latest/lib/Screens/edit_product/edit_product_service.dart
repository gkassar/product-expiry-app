import 'dart:convert';

import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http ;
import 'package:store/config/user_information.dart';
import 'package:store/models/product_edit.dart';
import 'package:store/models/product_send.dart';

class EditProductService{
  var message ;


  Future<bool> editProduct(ProductEdit productEdit,String token,String id) async{
    late Map<dynamic,dynamic> ratioss={"a":"a"};
    late Map<dynamic,dynamic> datess={"a":"a"};
    late Map<dynamic,dynamic> theREST={"a":"a"};

    for(int i=0;i<productEdit.discounts.length;i++){
      ratioss['ratio['+i.toString()+']'] = productEdit.discounts[i].toString();
    }

    for(int i=0;i<productEdit.dates.length;i++){
      datess['date['+i.toString()+']']=productEdit.dates[i].toString();
    }
    print(datess);
    theREST ={
      'name':productEdit.name,
      "encodedImage":productEdit.encodedImage,
      "imageName":productEdit.imageName,
      "category":productEdit.category,
      "quantity":productEdit.quantity.toString(),
      "numOfDiscounts":productEdit.count.toString(),
      "price":productEdit.price.toString(),
    };
    theREST.addAll(ratioss);
    theREST.addAll(datess);


    var url =Uri.parse(ServerConfig.domainNameServer+ServerConfig.edit_product+UserInformation.Product_id);
    var response = await http.post(

        url,

        headers: {

          'Accept' : 'application/json',
          'Authorization':'Bearer '+token,


        },

        body: theREST


    );
    print(response.statusCode);
    print(response.body);


    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return true;
    }
    else if(response.statusCode==401){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return false;
    }
    else{
      return false;
    }

  }
  Future<bool> deleteProduct(String token) async{

    var url =Uri.parse(ServerConfig.domainNameServer+ServerConfig.delete_product+UserInformation.Product_id);
    print(url);
    var response = await http.delete(

      url,

      headers: {

        'Accept' : 'application/json',
        'Authorization':'Bearer '+token,


      },




    );
    print(response.statusCode);
    print(response.body);


    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return true;
    }
    else if(response.statusCode==401){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return false;
    }
    else{
      return false;
    }

  }

}