

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/product_details/product_details_controller.dart';
import 'package:store/config/server_covig.dart';
import 'package:store/config/user_information.dart';
import 'package:store/constants.dart';
import 'package:http/http.dart' as http;

import 'package:store/models/product_details.dart';

class ProductDetails extends StatefulWidget {
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  ProductDetailsController controller = ProductDetailsController();

  Future<Datum> fetchAlbum() async {
//print(UserInformation.Product_id);
    final response = await http
        .get(Uri.parse(ServerConfig.domainNameServer + ServerConfig.product_details +UserInformation.Product_id),

        headers: {

          'Accept': 'application/json',
          'Authorization':'Bearer '+UserInformation.User_Token,

        }

    );


    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      // then parse the JSON.

      var res = jsonDecode(response.body);
      print(res["data"][0]);
      return Datum.fromJson(res["data"][0]);
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
  }
  late Future<Datum> futureAlbum;

  @override
  void initState() {
    super.initState();
    futureAlbum = fetchAlbum();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: kMainColor,
        appBar: AppBar(
          backgroundColor: kOrange,
          title: Padding(
            padding: EdgeInsets.symmetric(horizontal: 70),
            child: Text(
              'Product Details'.tr,
              style: TextStyle(
                color: kFont,
              ),
            ),
          ),
        ),
        body: FutureBuilder<Datum>(
          future: futureAlbum,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              print(snapshot.data);
              return  Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      Column(
                        children: [
                          Text(
                            'Main Details:'.tr,
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                            width: 90,
                            child: Divider(
                              color: kGrey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: kBorderColor,
                          ),
                          child: Image(image: NetworkImage(ServerConfig.image_server + snapshot.data!.image))),
                      Container(
                        color: kMainColor,

                        width: 200,
                        child: Column(

                          children: [

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  SizedBox(height: 10,),
                                  Text(
                                    'Name:'.tr,
                                    style: TextStyle(
                                      color: kGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Padding(

                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    snapshot.data!.name,
                                    //'Cow Milk',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(

                                    'Price:'.tr,
                                    style: TextStyle(
                                      color: kGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    //controller.getProductInfoList[0].price
                                    snapshot.data!.price.toString(),
                                    //'12.49',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    'Quantity Left:'.tr,
                                    style: TextStyle(
                                      color: kGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    //controller.getProductInfoList[0].quantity
                                    snapshot.data!.quantity.toString(),
                                    //'4 Units',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    'Category:'.tr,
                                    style: TextStyle(
                                      color: kGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    //controller.getProductInfoList[0].category
                                    snapshot.data!.category.toString(),
                                    //'Dairy',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    'Expiration Date'.tr,
                                    style: TextStyle(
                                      color: kGrey,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                children: [
                                  Text(
                                    //controller.getProductInfoList[0].expiration
                                    snapshot.data!.expiration.day.toString()+'-'+snapshot.data!.expiration.month.toString()+'-'+snapshot.data!.expiration.year.toString(),
                                    //'22/12/2021',
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // SizedBox(
                            //   width: 10,
                            //  ),




                          ],
                        ),

                      ),
                    ],
                  ),
                  SizedBox(
                    height: 50,
                    width: 370,
                    child: Divider(
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      Column(
                        children: [
                          Text(
                            'Social Statistics:'.tr,
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                            width: 120,
                            child: Divider(
                              color: kGrey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Likes:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getProductInfoList[0].likes
                              snapshot.data!.likes.toString(),
                              //'90',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Views:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getProductInfoList[0].views,
                              snapshot.data!.views.toString(),
                              //'125',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Comments:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getProductInfoList[0].commentsNo
                              snapshot.data!.commentsNo.toString(),
                              //'32',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 40,
                    width: 370,
                    child: Divider(
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      Column(
                        children: [
                          Text(
                            'Additional Information:'.tr,
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                            width: 160,
                            child: Divider(
                              color: kGrey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Product Owner:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getUserInfoList[0].name
                              //'nicolass911',
                              snapshot.data!.userName,
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Email:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getUserInfoList[0].email
                              snapshot.data!.email.toString(),
                              //'nicolasalahmar@gmail.com',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text(
                              'Phone:'.tr,
                              style: TextStyle(color: kGrey),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              //controller.getUserInfoList[0].phone
                              snapshot.data!.phone.toString(),
                              //'+963058438304',
                              style: TextStyle(color: Colors.red),
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Padding(
                      padding: EdgeInsets.only(right: 35,top: 45,left: 0),
                      child: IconButton(onPressed: (){
                      if(snapshot.data!.personallyLiked==true){
                        RemoveLike();
                      }else if(snapshot.data!.personallyLiked==false){
                        AddLike();
                      }
                      }, icon: Icon(snapshot.data!.personallyLiked==true ? Icons.favorite_outlined :  Icons.favorite_outline,
                        color: Colors.red,

                        size: 60,

                      )),
                    ),
                  ),

                ],
              );
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            }

            // By default, show a loading spinner.
            return const CircularProgressIndicator();
          },
        )




    );
  }

  void RemoveLike()async{
    await controller.removeLikeOnClick();
  }

  void AddLike()async{
    await controller.addLikeOnClick();
  }
}

