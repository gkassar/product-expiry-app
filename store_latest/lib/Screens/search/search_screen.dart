import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/edit_product/edit_product_controller.dart';
import 'package:store/Screens/search/searche_controller.dart';
import 'package:store/config/server_covig.dart';
import 'package:store/config/user_information.dart';
import 'package:store/constants.dart';

class SearchScreen extends StatelessWidget {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  SearchController controller = Get.find();
  //CommentsController controller2=Get.find();
  EditProductController controller3=Get.find();
  bool searchBool=false;
  @override
  Widget build(BuildContext context) {
    return

      Scaffold(
        backgroundColor: kMainColor,
        body: SafeArea(
          child: ListView(


            children: [
              SizedBox(height: 15,),
              Center(
                child: Form(
                  key: _globalKey,
                  child: Container(
                    width: 350,
                    height: 60,
                    child: TextFormField(

                      onChanged: (value) {
                        controller.search=value;
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Search Is Empty ! '.tr;
                        }
                      },
                      cursorColor: kMainColor,
                      decoration: InputDecoration(
                        hintText: 'What are you looking for'.tr,
                        prefixIcon: GestureDetector(
                          onTap: (){
                            if (_globalKey.currentState!.validate()) {
                              //do something
                              //Navigator.pushNamed(context, Home.id);
                              onClick();

                            }
                          },
                          child: Icon(
                            Icons.search,
                            color: kOrange,
                          ),
                        ),
                        filled: true,
                        fillColor: kBorderColor,
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: Color(0xFFFF6B00),
                            )),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFFF6B00),
                            )),
                        border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFFF6B00),
                            )),
                      ),
                    ),

                  ),
                ),
              ),
              SizedBox(height: 20,),
              Obx((){
                if(controller.isLoading.isTrue){
                  return Center(
                    child: CircularProgressIndicator(
                      color: kOrange,
                    ),
                  );
                }
                return Opacity(
                  opacity: 0.9,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: kMainColor,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(20),
                            topLeft: Radius.circular(20),
                          ),
                        ),
                        height: MediaQuery.of(context).size.height -200,
                        child: GridView.builder(
                            itemCount: controller.searchList.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7,
                            ),
                            itemBuilder: (context, index) => Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 15),
                              child: Stack(
                                children: [
                                  Container(
                                    height: 190,
                                    width: 170,
                                    child: GestureDetector(
                                      onTap: (){
                                        UserInformation.Product_id=controller.searchList[index].productId.toString();
                                        Get.toNamed('/details');
                                      },
                                      onDoubleTap: (){

                                      },
                                      child: Image(
                                        image: NetworkImage(ServerConfig.image_server+controller.searchList[index].image),
                                      ),
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(30),
                                          topRight: Radius.circular(30)),
                                      color: kBorderColor,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 4,
                                    child: Container(
                                      width: 170,
                                      height: 70,
                                      decoration: BoxDecoration(
                                        color: kOrange,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(30),
                                            bottomRight: Radius.circular(30)),
                                      ),
                                      child: Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 5, vertical: 0),
                                                child: Text(
                                                  controller.searchList[index].name,
                                                  style: TextStyle(color: kFont,
                                                    fontWeight: FontWeight.bold,

                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 5, vertical: 0),
                                                child: Text(
                                                  controller.searchList[index].price.toString(),
                                                  style: TextStyle(color: kFont,
                                                    fontWeight: FontWeight.bold,),
                                                ),
                                              ),
                                              // Padding(
                                              //   padding: const EdgeInsets.symmetric(
                                              //       horizontal: 5, vertical: 0),
                                              //   child: Text(
                                              //     'Expiration Date',
                                              //     style: TextStyle(color: kFont,
                                              //       fontWeight: FontWeight.bold,),
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 7,
                                            child: VerticalDivider(
                                              thickness: 2,
                                              color: kFont,
                                              indent: 8,
                                              endIndent: 10,
                                            ),
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    bottom: 0, top: 2),
                                                child: Icon(
                                                  Icons.visibility_outlined,
                                                  size: 18,
                                                  color: kFont,
                                                ),
                                              ),

                                              //SizedBox(height: 2,),

                                              GestureDetector(
                                                onTap: (){

                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.only(bottom: 3),
                                                  child: Icon(
                                                    Icons.thumb_up_off_alt_outlined,
                                                    size: 18,
                                                    color: kFont,
                                                  ),
                                                ),
                                              ),

                                              GestureDetector(
                                                onTap: (){
                                                  // controller2.productId=controller.searchList[index].productId;
                                                  UserInformation.Product_id=controller.searchList[index].productId.toString();
                                                  Get.toNamed('/comments');
                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.only(bottom: 3),
                                                  child: Icon(
                                                    Icons.textsms_outlined,
                                                    size: 18,
                                                    color: kFont,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(top: 2),
                                                child: Text(
                                                  controller.searchList[index].views.toString(),
                                                  style: TextStyle(
                                                    color: kFont,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: (){

                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.only(top: 2),
                                                  child: Text(
                                                    controller.searchList[index].likes.toString(),
                                                    style: TextStyle(
                                                      color: kFont,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: (){
                                                  // controller2.productId=controller.searchList[index].productId;
                                                  Get.toNamed('/comments');
                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.only(top: 2),
                                                  child: Text(
                                                    controller.searchList[index].comments_no.toString(),
                                                    style: TextStyle(
                                                      color: kFont,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(left: 135,top: 5),
                                    child: GestureDetector(
                                      onTap: (){
                                        UserInformation.Product_id=controller.searchList[index].productId.toString();
                                        Get.toNamed('/details');
                                        //Navigator.pushNamed(context, EditProduct.id);
                                      },

                                      child: Icon(Icons.info,
                                        color: kGrey,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )),
                      ),
                    ),
                  ),
                );
              })


            ],
          ),



        ),



      );
  }
  void onClick() async {
    //EasyLoading.show(
    //indicator: CircularProgressIndicator(color:kOrange,),
    //   status: 'Loading...',
    //
    //   dismissOnTap: true,
    // );

    await controller.searchOnClick();

  }

}
