import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/products/products_controller.dart';
import 'package:store/constants.dart';
import 'package:store/models/products_model.dart';

class Sort extends StatelessWidget {
  List<Datum> viewsList=[];
  List<Datum>priceList=[];
  List<Datum> likesList=[];
ProductsController controller = ProductsController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kOrange,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 110),
          child: Center(
            child: Text('Sort'.tr,
            style: TextStyle(
              color: kBorderColor,
            ),
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFF232323),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: Color(0xFF232323),
          ),
          height: 700.0,
          width: 500,
          child: Column(

            children: [
              SizedBox(height: 60,),
              Row(
                //Row 1
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 50.0,
                        backgroundColor: Color(0xFF6E6E6E),
                        child: IconButton(

                          icon: const Icon(Icons.thumb_up),
                          iconSize: 70.0,
                          color: Color(0xFFE8E8E8),
                          onPressed: () {
                             likesList = controller.productsList;
                            likesList.sort((a,b)=>a.likes.compareTo(b.likes));
                             Get.toNamed('/likes');

                          },
                        ),
                      ),
                      Text(
                        "Likes".tr,
                        style: TextStyle(
                          fontFamily: 'Montserrat_Regular',
                          color: Color(0xFFE5E5E5),
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 50.0,
                        backgroundColor: Color(0xFF6E6E6E),
                        child: IconButton(
                          icon: const Icon(Icons.paid),
                          iconSize: 60.0,
                          color: Color(0xFFE8E8E8),
                          onPressed: () {
                            priceList = controller.productsList;
                            priceList.sort((a,b)=>a.price.compareTo(b.price));
                            Get.toNamed('/price');

                          },
                        ),
                      ),
                      Text(
                        "Price".tr,
                        style: TextStyle(
                          fontFamily: 'Montserrat_Regular',
                          color: Color(0xFFE5E5E5),
                          fontSize: 20.0,
                        ),
                      )
                    ],
                  ),
                ],
              ),
              SizedBox(height: 60,),
              Row(
                //Row 2
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 50.0,
                        backgroundColor: Color(0xFF6E6E6E),
                        child: IconButton(
                          icon: const Icon(Icons.remove_red_eye),
                          iconSize: 70.0,
                          color: Color(0xFFE8E8E8),
                          onPressed: () {
                             viewsList = controller.productsList;
                            viewsList.sort((a,b)=>a.views.compareTo(b.views));
                            Get.toNamed('/views');
                          },
                        ),
                      ),
                      Text(
                        "Views".tr,
                        style: TextStyle(
                          fontFamily: 'Montserrat_Regular',
                          color: Color(0xFFE5E5E5),
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),

                  // Column(
                  //   children: [
                  //     CircleAvatar(
                  //       radius: 50.0,
                  //       backgroundColor: Color(0xFF6E6E6E),
                  //       child: IconButton(
                  //         icon: const Icon(Icons.assessment),
                  //         iconSize: 60.0,
                  //         color: Color(0xFFE8E8E8),
                  //         onPressed: () {
                  //
                  //         },
                  //       ),
                  //     ),
                  //     Text(
                  //       "Category",
                  //       style: TextStyle(
                  //         fontFamily: 'Montserrat_Regular',
                  //         color: Color(0xFFE5E5E5),
                  //         fontSize: 20.0,
                  //       ),
                  //     )
                  //   ],
                  // ),
                ],
              ),
              SizedBox(height: 60,),
              // Row(
              //   //Row 3
              //   mainAxisAlignment: MainAxisAlignment.spaceAround,
              //   children: [
              //     Column(
              //       children: [
              //         CircleAvatar(
              //           radius: 50.0,
              //           backgroundColor: Color(0xFF6E6E6E),
              //           child: IconButton(
              //             icon: const Icon(Icons.thumb_up),
              //             iconSize: 50.0,
              //             color: Color(0xFFE8E8E8),
              //             onPressed: () {
              //
              //             },
              //           ),
              //         ),
              //         Text(
              //           "Likes",
              //           style: TextStyle(
              //             fontFamily: 'Montserrat_Regular',
              //             color: Color(0xFFE5E5E5),
              //             fontSize: 20.0,
              //           ),
              //         ),
              //       ],
              //     ),
              //     Column(
              //       children: [
              //         CircleAvatar(
              //           radius: 50.0,
              //           backgroundColor: Color(0xFF6E6E6E),
              //           child: IconButton(
              //             icon: const Icon(Icons.remove_red_eye),
              //             iconSize: 60.0,
              //             color: Color(0xFFE8E8E8),
              //             onPressed: () {
              //
              //             },
              //           ),
              //         ),
              //         Text(
              //           "Views",
              //           style: TextStyle(
              //             fontFamily: 'Montserrat_Regular',
              //             color: Color(0xFFE5E5E5),
              //             fontSize: 20.0,
              //           ),
              //         )
              //       ],
              //     ),
              //   ],
              // ),
              Column(
                //Row 4
                  children: [
                    // TextButton(
                    //   onPressed: () {},
                    //   child: Container(
                    //     margin: EdgeInsets.symmetric(vertical: 10.0),
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(7.0),
                    //       color: Color(0xFFFF6B00),
                    //     ),
                    //     height: 50.0,
                    //     width: 150.0,
                    //     child: Center(
                    //       child: Text(
                    //         "Order",
                    //         style: TextStyle(
                    //           color: Color(0xFFE9E9E9),
                    //           fontFamily: 'Montserrat_Regular',
                    //           fontSize: 20,
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    TextButton(
                      onPressed: () {

                        Get.offNamed('/home');

                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7.0),
                          color: Color(0xFFFF6B00),
                        ),
                        height: 50.0,
                        width: 150.0,
                        child: Center(
                          child: Text(
                            'Reset'.tr,
                            style: TextStyle(
                              color: Color(0xFFE9E9E9),
                              fontFamily: 'Montserrat_Regular',
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]),
            ],
          ),
        ),
      ),
    );
  }
}
