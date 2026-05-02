import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:store/Screens/add_product/addproducts_controller.dart';
import 'package:store/Widgets/app_logo.dart';
import 'package:store/Widgets/custom_text_field.dart';
import 'package:store/Widgets/custom_text_field2.dart';
import 'package:image_picker/image_picker.dart';
import 'package:store/constants.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddProduct extends StatefulWidget {


  @override
  _AddProductState createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  List<int> text=[1,2,3,4];
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  AddProductController controller=AddProductController();
  DateTime? _dateTime1 ;
  DateTime? _dateTime2 ;
  DateTime? _dateTime3 ;
Color nameColor=kGrey;

  final category = [
    'dairy'.tr,
    'meats'.tr,
    'grains'.tr,
    'cleaners'.tr,
    'canned'.tr,
    'beverages'.tr,
    'others'.tr
  ];


  String? value;


   File? _file1;
  bool icon1color=false;
  bool icon2color=false;
  Future camerapicker() async {
    final myfile = await ImagePicker().pickImage(source: ImageSource.camera);
    setState(() {
      _file1 = File(myfile!.path);
      if(myfile != null){
      icon1color = !icon1color;}
      icon2color = false;
    });
  }

  Future gellarypicker() async {
    final myfile = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {

      _file1 = File(myfile!.path);
      if(myfile != null){
      icon2color = !icon2color;
      icon1color = false;
      }
    });
  }
  Future upload()async{
    if(_file1==null) { return;}
    String base64=base64Encode(_file1!.readAsBytesSync());
    String imagename=_file1!.path.split("/").last;
    controller.encodedImage=base64;
    controller.imageName=imagename;

  }
  void onClick() async {
    // EasyLoading.show(
    //   status: 'Loading...',
    // );
  //  print(controller.message);

    await controller.addProductOnClick();
    if (controller.addProductStatus) {

      EasyLoading.showSuccess(controller.message);
      Get.offNamed('/home');
    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kMainColor,
      appBar: AppBar(
        backgroundColor: kOrange,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 125),
          child: Text(
            'Add Product'.tr,
            style: TextStyle(
              color: kFont,
            ),
          ),
        ),
      ),
      body: Form(
        key: _globalKey,
        child: ListView(
          children: [
            SizedBox(
              height: 100,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextFormField(
                //controller: productNameController,
                onChanged: (value){
                  controller.name=value;

                },
                validator: (value){
                  if(value!.isEmpty){
                    return 'Name is empty ! '.tr;
                  }
                },
                style: TextStyle(
                  color: Colors.white,
                ),
                //badge_outlined
                cursorColor: kOrange,

                decoration: InputDecoration(


                  contentPadding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                  hintText: 'Name'.tr,
                  hintStyle: TextStyle(color: kGrey),
                  focusedBorder: UnderlineInputBorder(

                    borderSide: BorderSide(color: kOrange),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kGrey),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextFormField(
               // controller: productQuantityController,
                onChanged: (value){
                  controller.quantity=value;
                },
                validator: (value){
                  if(value!.isEmpty){
                    return 'Value is empty ! '.tr;
                  }
                  else if (double.parse(value)<=0){
                    return 'Please enter a positive value ! '.tr;
                  }
                },
                style: TextStyle(
                  color: Colors.white,
                ),
                cursorColor: kOrange,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Quantity'.tr,
                  hintStyle: TextStyle(color: kGrey),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kOrange),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kGrey),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextFormField(
                //controller: productPriceController,
                onChanged: (value){
                  controller.price=value;
                },
                validator: (value){
                  if(value!.isEmpty){
                    return 'Value is empty ! '.tr;
                  }
                  else if (double.parse(value)<=0){
                    return 'Please enter a positive value ! '.tr;
                  }
                },
                style: TextStyle(
                  color: Colors.white,
                ),
                cursorColor: kOrange,
                decoration: InputDecoration(



                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Price'.tr,
                  hintStyle: TextStyle(color: kGrey),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kOrange),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kGrey),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextFormField(
                //controller: productPriceController,
                onChanged: (value){
                 controller.count.value=int.parse(value);
                },
                validator: (value){
                  if(value!.isEmpty){
                    return 'Value is empty ! '.tr;
                  }
                  else if (int.parse(value)<0){
                    return 'Please enter a positive value ! '.tr;
                  }
                  else if(int.parse(value)>60){
                    return "Can\'t make more than 60 discounts".tr;
                  }

                },
                keyboardType: TextInputType.number,
                style: TextStyle(
                  color: Colors.white,
                ),
                cursorColor: kOrange,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Discounts Number '.tr,
                  hintStyle: TextStyle(color: kGrey),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kOrange),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kGrey),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),

         Obx((){
          return Column(
             children: [
               for(int i=1;i<=controller.count.value;i++)Padding(

                 padding: EdgeInsets.symmetric(horizontal: 50),
                 child: TextFormField(
                   //controller: firstDiscountController,
                   onChanged: (value){

                     controller.discounts[i-1]=double.parse(value);


                   },
                   validator: (value){
                     if(value!.isEmpty){
                       return 'Value is empty ! '.tr;
                     }
                     else if (double.parse(value)<=0){
                       return 'Please enter a positive value ! '.tr;
                     }
                   },

                   style: TextStyle(
                     color: Colors.white,
                   ),
                   cursorColor: kOrange,
                   decoration: InputDecoration(
                     contentPadding: EdgeInsets.symmetric(horizontal: 20),
                     hintText: 'Discount $i'.tr,
                     hintStyle: TextStyle(color: kGrey),
                     focusedBorder: UnderlineInputBorder(
                       borderSide: BorderSide(color: kOrange),
                     ),
                     enabledBorder: UnderlineInputBorder(
                       borderSide: BorderSide(color: kGrey),
                     ),
                   ),
                 ),
               ),for(int j=1;j<=controller.count.value-1;j++) Padding(
                 padding: EdgeInsets.symmetric(horizontal: 50,vertical: 5),
                 child: Container(
                   height: 35,
                   decoration: BoxDecoration(
                     border: Border.all(color: kOrange),
                     borderRadius: BorderRadius.circular(20),
                     color: kBorderColor,
                   ),
                   child: Row(
                     children: [
                       SizedBox(
                         width: 10,
                       ),
                       GestureDetector(

                           onTap: () {

                             showDatePicker(

                                 context: context,
                                 initialDate: DateTime.now(),
                                 firstDate: DateTime(2021),
                                 lastDate: DateTime(2023))
                                 .then((date) {

                               setState(() {
                                 //_dateTime1 = date;
                                 controller.Dates[j-1]=date;

                               });
                             });
                           },

                           child: Icon(
                             Icons.calendar_today,
                             color:controller.Dates[j-1]=='' ?  kGrey:kOrange,
                           )),
                       SizedBox(
                         width: 30,
                       ),

                       Text(

                         controller.Dates[j-1] == ''
                             ? 'Pick The Discount $j Date'.tr
                             : controller.Dates[j-1].toString(),
                         style: TextStyle(
                           color: kGrey,
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
             ],
           );
         }),
            //  Padding(
            //    padding: EdgeInsets.symmetric(horizontal: 50),
            //    child: TextFormField(
            //      //controller: firstDiscountController,
            //      onChanged: (value){
            //
            //        controller.firstDiscount=value;
            //
            //      },
            //      style: TextStyle(
            //        color: Colors.white,
            //      ),
            //      cursorColor: kOrange,
            //      decoration: InputDecoration(
            //        contentPadding: EdgeInsets.symmetric(horizontal: 20),
            //        hintText: 'First Discount'.tr,
            //        hintStyle: TextStyle(color: kGrey),
            //        focusedBorder: UnderlineInputBorder(
            //          borderSide: BorderSide(color: kOrange),
            //        ),
            //        enabledBorder: UnderlineInputBorder(
            //          borderSide: BorderSide(color: kGrey),
            //        ),
            //      ),
            //    ),
            //  ),
            //  SizedBox(
            //    height: 10,
            //  ),
            //  Padding(
            //    padding: EdgeInsets.symmetric(horizontal: 50),
            //    child: Container(
            //      height: 35,
            //      decoration: BoxDecoration(
            //        border: Border.all(color: kOrange),
            //        borderRadius: BorderRadius.circular(20),
            //        color: kBorderColor,
            //      ),
            //      child: Row(
            //        children: [
            //          SizedBox(
            //            width: 10,
            //          ),
            //          GestureDetector(
            //
            //              onTap: () {
            //                showDatePicker(
            //                    context: context,
            //                    initialDate: DateTime.now(),
            //                    firstDate: DateTime(2021),
            //                    lastDate: DateTime(2023))
            //                    .then((date) {
            //                  setState(() {
            //                    _dateTime1 = date;
            //                    controller.firstDate=date.toString();
            //                  });
            //                });
            //              },
            //              child: Icon(
            //                Icons.calendar_today,
            //                color: kGrey,
            //              )),
            //          SizedBox(
            //            width: 30,
            //          ),
            //          Text(
            //            _dateTime1 == null
            //                ? 'Pick The First Discount Date'.tr
            //                : _dateTime1.toString(),
            //            style: TextStyle(
            //              color: kGrey,
            //            ),
            //          ),
            //        ],
            //      ),
            //    ),
            //  ),
            //  SizedBox(
            //    height: 10,
            //  ),
            //
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 50),
            //   child: TextFormField(
            //     //controller: secondDiscountController,
            //     onChanged: (value){
            //       controller.secondDiscount=value;
            //     },
            //     style: TextStyle(
            //       color: Colors.white,
            //     ),
            //     cursorColor: kOrange,
            //     decoration: InputDecoration(
            //       contentPadding: EdgeInsets.symmetric(horizontal: 20),
            //       hintText: 'Second Discount'.tr,
            //       hintStyle: TextStyle(color: kGrey),
            //       focusedBorder: UnderlineInputBorder(
            //         borderSide: BorderSide(color: kOrange),
            //       ),
            //       enabledBorder: UnderlineInputBorder(
            //         borderSide: BorderSide(color: kGrey),
            //       ),
            //     ),
            //   ),
            // ),
            // SizedBox(
            //   height: 10,
            // ),
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 50),
            //   child: Container(
            //     height: 35,
            //     decoration: BoxDecoration(
            //       border: Border.all(color: kOrange),
            //       borderRadius: BorderRadius.circular(20),
            //       color: kBorderColor,
            //     ),
            //     child: Row(
            //       children: [
            //         SizedBox(
            //           width: 10,
            //         ),
            //         GestureDetector(
            //             onTap: () {
            //               showDatePicker(
            //                       context: context,
            //                       initialDate: DateTime.now(),
            //                       firstDate: DateTime(2021),
            //                       lastDate: DateTime(2023))
            //                   .then((date) {
            //                 setState(() {
            //                   _dateTime2 = date;
            //                   controller.secondDate=date.toString();
            //                 });
            //               });
            //             },
            //             child: Icon(
            //               Icons.calendar_today,
            //               color: kGrey,
            //             )),
            //         SizedBox(
            //           width: 30,
            //         ),
            //         Text(
            //           _dateTime2 == null
            //               ? 'Pick The Second Discount Date'.tr
            //               : _dateTime2.toString(),
            //           style: TextStyle(
            //             color: kGrey,
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            // SizedBox(
            //   height: 10,
            // ),
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 50),
            //   child: TextFormField(
            //     //controller: secondDiscountController,
            //     onChanged: (value){
            //       controller.thirdDiscount=value;
            //     },
            //     style: TextStyle(
            //       color: Colors.white,
            //     ),
            //     cursorColor: kOrange,
            //     decoration: InputDecoration(
            //       contentPadding: EdgeInsets.symmetric(horizontal: 20),
            //       hintText: 'Third Discount'.tr,
            //       hintStyle: TextStyle(color: kGrey),
            //       focusedBorder: UnderlineInputBorder(
            //         borderSide: BorderSide(color: kOrange),
            //       ),
            //       enabledBorder: UnderlineInputBorder(
            //         borderSide: BorderSide(color: kGrey),
            //       ),
            //     ),
            //   ),
            // ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Container(
                height: 35,
                decoration: BoxDecoration(
                  border: Border.all(color: kOrange),
                  borderRadius: BorderRadius.circular(20),
                  color: kBorderColor,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                        onTap: () {
                          showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2021),
                                  lastDate: DateTime(2023))
                              .then((date) {
                            setState(() {
                              _dateTime3 = date;
                              controller.expirationDate=date.toString();
                            });
                          });
                        },
                        child: Icon(
                          Icons.assignment_late,
                          color: _dateTime3==null ? kGrey : kOrange,
                        )),
                    SizedBox(
                      width: 30,
                    ),
                    Text(
                      _dateTime3 == null
                          ? 'Pick The Expiration Date'.tr
                          : _dateTime3.toString(),
                      style: TextStyle(
                        color: kGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Container(
                height: 35,
                decoration: BoxDecoration(
                  color: kBorderColor,
                  border: Border.all(color: kOrange),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.assessment,
                      color: controller.category=='' ? kGrey : kOrange,
                    ),
                    SizedBox(
                      width: 75,
                    ),
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: false,
                        hint: Center(
                          child: Text(
                            'Categories'.tr,
                            style: TextStyle(
                              color: kGrey,
                            ),
                          ),
                        ),
                        value: value,
                        items: category.map(buildMenuItem).toList(),
                        onChanged: (value) {
                          setState(() {
                           this.value = value;
                            controller.category=value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Row(
                children: [
                  SizedBox(
                    width: 70,
                  ),
                  GestureDetector(
                    onTap: () {
                      camerapicker();

                    },

                    child: Icon(
                      Icons.add_a_photo_rounded,
                      color: icon1color==true ? kOrange : kGrey,
                      size: 50,
                    ),
                  ),
                  SizedBox(
                    width: 70,
                  ),
                  GestureDetector(
                    onTap: () {

                      setState(() {

                        gellarypicker();

                      });

                    },
                    child: Icon(
                      Icons.add_photo_alternate_sharp,
                      color:  icon2color ? kOrange : kGrey,
                      size: 55,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),

            SizedBox(
              height: 30,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 125),
              child: Container(
                  decoration: BoxDecoration(
                    color: kOrange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextButton(
                      onPressed: () {
    if (_globalKey.currentState!.validate()) {

      controller.updateLists(controller.discounts, controller.Dates, controller.count.value);
      print(controller.Dates.toString());
      print(controller.discounts.toString());

       upload();
        onClick();

    }




                      },
                      child: Text(
                        'Add Product'.tr,
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ))),
            ),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }

  DropdownMenuItem<String> buildMenuItem(String item) => DropdownMenuItem(
      value: item,

      child: Center(
        child: Text(
          item,
          style: TextStyle(
            color: kGrey,
          ),
        ),
      ));
}
