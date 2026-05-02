import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/edit_product/edit_product_controller.dart';
import 'package:store/Screens/product_details/product_details_controller.dart';
import 'package:store/Screens/profile/profile_controller.dart';
import 'package:store/config/server_covig.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/my_products.dart';
import '../../constants.dart';

class ProfileScreen extends StatelessWidget {

  ProfileController controller = Get.find();
  CommentsController controller2=Get.find();
  EditProductController controller3 = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMainColor,
      appBar: AppBar(
        backgroundColor: kOrange,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 125),
          child: Text(
            'My Profile'.tr,
            style: TextStyle(
              color: kFont,
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          Opacity(
            opacity: 0.9,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: 350,
                width: 200,
                decoration: BoxDecoration(
                  color: Color(0xFF5e5e5e),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 15, left: 15,right: 15),
                      child: Text(
                        'Main Information:'.tr,
                        style: TextStyle(
                          color: kBorderColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 1,
                      child: Divider(
                        endIndent: 255,
                        indent: 14,
                        color: kBorderColor,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 18, top: 18,right: 18),
                      child: Row(
                        children: [
                          Text(
                            'User Name:'.tr,
                            style: TextStyle(
                              color: kMainColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3),
                            child: Text(
                              controller.userInfoList[0].name,
                              style: TextStyle(
                                color: kOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 18, top: 18,right: 18),
                      child: Row(
                        children: [
                          Text(
                            'Email:'.tr,
                            style: TextStyle(
                              color: kMainColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3),
                            child: Text(
                              controller.userInfoList[0].email,
                              style: TextStyle(
                                color: kOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 18, top: 18,right: 18),
                      child: Row(
                        children: [
                          Text(
                            'Phone:'.tr,
                            style: TextStyle(
                              color: kMainColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3),
                            child: Text(
                              controller.userInfoList[0].phone.toString(),
                              style: TextStyle(
                                color: kOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 45, left: 60,right: 30),
                            child: Container(
                                width: 130,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: kOrange,
                                ),
                                child: TextButton(
                                  onPressed: () {

                                    onClickLogOut();

                                  },
                                  child: Text(
                                    'Log Out'.tr,
                                    style: TextStyle(
                                      color: kFont,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10, top: 45),
                            child: Container(
                                width: 130,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.red,
                                ),
                                child: TextButton(
                                  onPressed: () {
                                    onClickDelete();


                                  },
                                  child: Text(
                                    'Delete Account'.tr,
                                    style: TextStyle(
                                      color: kFont,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )),
                          ),
                        ],
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only( left: 60,right: 30,top: 20),
                            child: Obx((){
                              return Container(
                                  width: 130,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: controller.selectedLangBool.value ? kOrange :  Colors.white24,
                                  ),
                                  child: TextButton(
                                    onPressed: () {

                                      controller.selectedLang2 = 'en';

                                      controller.changeSelectedLang();
                                      Get.updateLocale(Locale(controller.selectedLang2));



                                    },
                                    child: Text(
                                      'English',
                                      style: TextStyle(
                                        color: kFont,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ));
                            },),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10,top: 20),
                            child: Obx((){
                              return Container(
                                  width: 130,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: controller.selectedLangBool.value ? Colors.white24 :  kOrange,
                                  ),
                                  child: TextButton(
                                    onPressed: () {

                                      controller.selectedLang2 = 'ar';

                                      controller.changeSelectedLang();
                                      Get.updateLocale(Locale(controller.selectedLang2));


                                    },
                                    child: Text(
                                      'العربية',
                                      style: TextStyle(
                                        color: kFont,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ));
                            })
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Opacity(
            opacity: 0.9,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF5e5e5e),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20),
                    ),
                  ),
                  height: MediaQuery.of(context).size.height - 450,
                  child: GridView.builder(
                      itemCount: controller.myProductsList.length,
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
                                onDoubleTap: (){

                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Image(
                                    image: NetworkImage(ServerConfig.image_server+controller.myProductsList[index].image),
                                  ),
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
                                            controller.myProductsList[index].name,
                                            style: TextStyle(color: kFont,
                                              fontWeight: FontWeight.bold,

                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 0),
                                          child: Text(
                                            controller.myProductsList[index].price.toString(),
                                            style: TextStyle(color: kFont,
                                              fontWeight: FontWeight.bold,),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 0),
                                          child: Text(
                                            'Expiration Date',
                                            style: TextStyle(color: kFont,
                                              fontWeight: FontWeight.bold,),
                                          ),
                                        ),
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

                                        Padding(
                                          padding: EdgeInsets.only(bottom: 3),
                                          child: GestureDetector(
                                            onTap: (){
                                              controller2.productId=controller.myProductsList[index].productId;

                                              Get.toNamed('/comments');
                                            },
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
                                            controller.myProductsList[index].views.toString(),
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
                                              controller.myProductsList[index].likes.toString(),
                                              style: TextStyle(
                                                color: kFont,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                        onTap: (){
                                          controller2.productId=controller.myProductsList[index].productId;
                                          Get.toNamed('/comments');
                                        },
                                          child: Padding(
                                            padding: EdgeInsets.only(top: 2),
                                            child: Text(
                                              controller.myProductsList[index].commentsNo.toString(),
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
                                  //controller3.id=controller.myProductsList[index].productId;
                                  UserInformation.Product_id=controller.myProductsList[index].productId.toString();
                                  Get.toNamed('edit');
                                },

                                child: Icon(Icons.edit,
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
          )
        ],
      ),
    );
  }
  void onClickLogOut() async {
    EasyLoading.show(
      status: 'Loading...',

    );

    await controller.logOutOnClick();
    if (controller.logOutStatus) {
      Get.offNamed('/login');
      EasyLoading.showSuccess(controller.message);

    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }
  void onClickDelete() async {
    EasyLoading.show(
      status: 'Loading...',
      dismissOnTap: true,

    );

    await controller.deleteOnClick();
    if (controller.deleteStatus) {

      EasyLoading.showSuccess(controller.message);
      Get.offNamed('/login');
    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }
}
