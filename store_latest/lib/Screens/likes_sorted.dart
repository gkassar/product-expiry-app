import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/products/products_controller.dart';
import 'package:store/Screens/profile/profile_controller.dart';
import 'package:store/Screens/sort.dart';

import '../constants.dart';
import 'comments/comments_controller.dart';

class LikesSorted extends StatelessWidget {

  ProductsController controller = Get.find();
  CommentsController controller2 = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: kOrange,
        title: Row(
          children: [
            Padding(

              padding: EdgeInsets.only(left: 100),
              child: Text(
                'Products'.tr,
                style: TextStyle(
                  color: kFont,
                ),
              ),
            ),


          ],
        ),
      ),
      backgroundColor: kMainColor,
      body: Directionality(
          textDirection: TextDirection.ltr,
          child: Obx((){
            if(controller.isLoading.isTrue){
              return Center(
                child: CircularProgressIndicator(

                  color: kOrange,
                ),
              );
            }
            return Padding(
              padding: EdgeInsets.all(15),
              child: GridView.builder(
                  itemCount: controller.productsList.length,

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,

                  ),
                  itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Stack(
                      children: [
                        Container(
                          height: 190,
                          width: 170,
                          child: GestureDetector(
                            onDoubleTap: (){

                            },
                            child: Image(
                              image: NetworkImage(Sort().likesList[index].image),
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
                          bottom: -7,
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 0),
                                      child: Text(
                                        Sort().likesList[index].name,
                                        style: TextStyle(color: kFont,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 0),
                                      child: Text(
                                        Sort().likesList[index].productId.toString(),
                                        style: TextStyle(color: kFont,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    // Padding(
                                    //   padding: const EdgeInsets.symmetric(
                                    //       horizontal: 5, vertical: 0),
                                    //   child: Text(
                                    //     controller.productsList[index].,
                                    //     style: TextStyle(color: kFont,
                                    //       fontWeight: FontWeight.bold,
                                    //     ),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding:
                                      EdgeInsets.only(bottom: 0, top: 2),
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
                                        controller2.productId=Sort().likesList[index].productId;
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
                                      padding: EdgeInsets.only(top: 2,left: 2),
                                      child: Text(
                                       Sort().likesList[index].views.toString(),
                                        style: TextStyle(
                                          color: kFont,
                                          fontWeight: FontWeight.bold,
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
                                         Sort().likesList[index].likes.toString(),
                                          style: TextStyle(
                                            color: kFont,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: (){
                                        controller2.productId=Sort().likesList[index].productId;
                                        Get.toNamed('/comments');
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(top: 2),
                                        child: Text(
                                          Sort().likesList[index].commentsNo.toString(),
                                          style: TextStyle(
                                            color: kFont,
                                            fontWeight: FontWeight.bold,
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
                          padding: EdgeInsets.only(left: 135, top: 5),
                          child: GestureDetector(
                            onTap: () {
                              //Navigator.pushNamed(context, ProductDetails.id);
                              Get.toNamed('/details');
                            },
                            child: Icon(
                              Icons.info,
                              color: kGrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            );
          })
      ),

    );
  }
}
