import 'dart:convert';
import 'dart:ffi';

import 'package:store/config/server_covig.dart';
import 'package:http/http.dart' as http ;
import 'package:store/models/product_send.dart';

class AddProductService{
  var message ;
  var url =Uri.parse(ServerConfig.domainNameServer+ServerConfig.add_product);




  Future<bool> addProduct(Product product,String token) async{
    /*var body= {

    'name':product.name,
    'encodedImage':'rghdfhgncvb',
    'imageName':product.imageName,
    'expiration':product.expirationDate,
    'category':product.category,
    'quantity':product.quantity,
    'numOfDiscounts':product.count.toString(),
    'ratio':product.discounts.toString(),
    'date':product.dates.toString(),
    //'firstDate':product.firstDate,
    //'secondDate':product.secondDate,
    'price':product.price,
    //'firstRatio':product.firstDiscount,
    //'secondRatio':product.secondDiscount,
    //'thirdRatio':Discounts,

    };*/
    late Map<dynamic,dynamic> ratioss={"a":"a"};
    late Map<dynamic,dynamic> datess={"a":"a"};
    late Map<dynamic,dynamic> theREST={"a":"a"};

    for(int i=0;i<product.discounts.length;i++){
      ratioss['ratio['+i.toString()+']'] = product.discounts[i].toString();
    }

    for(int i=0;i<product.dates.length;i++){
      datess['date['+i.toString()+']']=product.dates[i].toString();
    }
    theREST ={
      'name':product.name,
      "encodedImage":product.encodedImage,
      "imageName":product.imageName,
      "expiration":product.expirationDate.toString(),
      "category":product.category,
      "quantity":product.quantity.toString(),
      "numOfDiscounts":product.count.toString(),
      //'ratio':product.discounts.toString(),
      "price":product.price.toString(),
    };

    theREST.addAll(ratioss);
    theREST.addAll(datess);


    print(datess);
    //var body2 = jsonEncode(body);
    var response = await http.post(

        url,

        headers: {

          //'Accept' : 'application/json',
          'Authorization':'Bearer '+token,


        },
      body:theREST
    );

    print(response.statusCode);
    print(response.body);


    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse;
      return true;
    }
    else if(response.statusCode==401){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse;
      return false;
    }
    else{
      return false;
    }

  }

}